---
title: How I Deploy My VPS From the Forgejo Running on It
date: "2026-12-23"
tags:
  - nix
  - forgejo
  - ci-cd
  - homelab
  - nixicle
---

My NixOS config lives in [nixicle](https://forgejo.haseebmajid.dev/hmajid2301/nixicle), which I host on my own
Forgejo. The Forgejo instance lives on my VPS, which is also configured by nixicle. So I wanted Forgejo to deploy
the VPS, which also means it deploys itself. It sounded simple enough 🙃.

## Background

I used to deploy from [GitLab CI over Tailscale](/posts/2025-07-10-how-to-use-tailscale-gitlab-ci-to-deploy-to-our-nix-homelab/).
Now nixicle lives on Forgejo, so the deploys moved too. I still deploy with
[deploy-rs](https://github.com/serokell/deploy-rs). There is a `Deploy` workflow in Forgejo Actions that
I start manually: pick a host, click run. It only works on `main`, and it never runs on a push.

```yaml {file=".forgejo/workflows/deploy.yml"}
on:
  workflow_dispatch:
    inputs:
      host:
        type: choice
        options: [vps, nas]
        required: true
jobs:
  deploy:
    if: forgejo.ref == 'refs/heads/main'
    runs-on: deploy
```

The catch was the `deploy` label, because only my desktop runner had it. So if my desktop was off, the job just
sat there waiting. That's not much use when I want to deploy a fix from my phone 📱.

## Let the VPS Deploy Itself

The VPS already has Forgejo runners, including one with the `nix` label that mounts the host's Nix store
([same idea as my GitLab runners](/posts/2026-12-15-how-i-setup-my-gitlab-runners-with-nix/)). So rather than setting
up a Fly box as a runner, I let VPS deploys run on any `nix` runner, and kept NAS on the desktop:

```yaml {file=".forgejo/workflows/deploy.yml" removed="1" added="2"}
runs-on: deploy
runs-on: ${{ inputs.host == 'vps' && 'nix' || 'deploy' }}
```

Then I trigger it with [fj](/posts/2026-12-03-til-how-to-log-fj-into-self-hosted-forgejo/):

```terminal
❯ fj actions dispatch deploy.yml main -I host=vps
```

It took a few runs to get working. Each run broke at a different step.

### 403 on My Private Assets Repo

The flake pulls in a private `nixicle-assets` repo. The job's own `forgejo.token` is scoped to the repo the job is
running in, so it isn't allowed to read another one. I already had a read-only token for this in normal CI, so I
reused it as a secret and pointed Git at it:

```bash
assets=https://renovate-bot:${NIXICLE_ASSETS_TOKEN}@forgejo.haseebmajid.dev/hmajid2301/nixicle-assets
git config --global --add url."$assets".insteadOf "ssh://git@git.haseebmajid.dev:2222/hmajid2301/nixicle-assets"
```

### The Job Container Isn't on My Tailnet

The next run built the whole VPS profile and then timed out SSHing to the VPS's Tailscale IP. The VPS is on the
tailnet, but the job runs in a Docker container on the VPS, and that container isn't. So I switched to the public
SSH hostname with a pinned host key, and added a quick check before the build. That way, if SSH is broken, the job
fails in 10 seconds rather than after a full build:

```bash
ssh -o BatchMode=yes -o ConnectTimeout=10 -o StrictHostKeyChecking=yes nixos@forgejo.haseebmajid.dev true
nix develop -c deploy ".#vps" --hostname forgejo.haseebmajid.dev --skip-checks
```

## Then It Deployed Itself to Death

This next one was a nasty one. The build worked and SSH worked, but then the deploy never finished, and Forgejo
returned a 502 Bad Gateway. Here is the activation log:

```text
stopping the following units: forgejo-runner-dind.service, forgejo.service, gothreads.service
```

and 15ms later the runner logged `context canceled`.

![The Forgejo runner on the VPS starts the deploy job. deploy-rs activates the new config, systemd stops Forgejo and the runner, the job container is removed before it can confirm, and the VPS rolls back with Forgejo left stopped.](self-deploy.svg)

Looking back, it makes sense. When NixOS switches to a new config, it restarts any service whose unit changed.
Forgejo and its runners had changed, so they got stopped, including the runner that was **running this job**.
The job container went with it, which killed the `deploy` client while it was still waiting to confirm.

deploy-rs has [magic rollback](https://github.com/serokell/deploy-rs#magic-rollback). If the client doesn't confirm
the new generation in time, the host rolls back. So every deploy got rolled back, and Forgejo was left stopped. My
last three deploys died at exactly this step.

### Fix: Don't Restart Forgejo on Switch

NixOS has a `restartIfChanged` option for this. Set it to `false` and `switch-to-configuration` leaves the service
running. The new config only applies the next time you restart it. I set it on the VPS only, my desktop runners
still restart like normal:

```nix {file="modules/aspects/services/forgejo.nix"}
systemd.services.forgejo.restartIfChanged = false;
```

```nix {file="modules/aspects/services/forgejo-runner.nix"}
systemd.services = {
  docker.restartIfChanged = !isVps;
  forgejo-runner-images.restartIfChanged = !isVps;
}
// lib.mapAttrs' (name: _:
  lib.nameValuePair "forgejo-runner-${name}" { restartIfChanged = !isVps; }
) runners;
```

`docker` is in that list on purpose. If Docker restarts, the job container dies too.

I was worried the deploy that adds this setting would still use the old one. It doesn't.
`switch-to-configuration-ng` reads `X-RestartIfChanged` from the **new** unit file, so the very first deploy with
this change was already safe.

### Restarting When I Want To

I do still need to restart Forgejo sometimes, for example when I update it. So there is an opt-in checkbox on the
workflow. When I tick it, the job schedules the restart for 60 seconds later. That way the job can finish and report
back before Forgejo goes down:

```yaml {file=".forgejo/workflows/deploy.yml"}
- name: Schedule Forgejo restart
  if: inputs.host == 'vps' && inputs.restart_forgejo
  run: |
    ssh -o BatchMode=yes nixos@forgejo.haseebmajid.dev \
      sudo systemd-run --on-active=60 --unit=forgejo-deferred-restart \
      systemctl restart docker.service forgejo.service forgejo-runner-nix.service ...
```

`systemd-run` creates a transient timer on the host, so it doesn't care that the job container is gone by then.

## Did It Work?

Yep, the next deploy went through Forgejo in about 3 minutes:

```text
stopping the following units: gothreads.service
NOT restarting the following changed units: docker.service, forgejo-runner-images.service,
  forgejo-runner-nix.service, forgejo-runner-register.service, forgejo.service
...
Activation succeeded!
Deployment confirmed.
```

Now I can deploy the VPS from my phone without my desktop on 🎉.

{{< notice type="info" title="Keep a Way Back In" >}}
If Forgejo or its runner is broken, it can't deploy its own fix. So I still keep plain `deploy .#vps` over SSH from
my laptop as the fallback.
{{< /notice >}}
