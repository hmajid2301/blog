---
title: How I Setup Renovate to Update My Nix Flake Inputs on Releases
date: "2026-12-18"
tags:
  - nix
  - renovate
  - ci-cd
  - nixicle
---

My [nixicle](https://gitlab.com/hmajid2301/nixicle) config is a flake, so every dependency is pinned somewhere. Most
inputs just float on a branch, like nixpkgs on `nixos-unstable`, and `flake.lock` decides exactly which commit I
build. But a handful are pinned in the flake source itself, to a specific GitHub release:

```nix
tuios.url = "github:Gaurav-Gosain/tuios/v0.13.3";
```

[TUIOS](https://github.com/Gaurav-Gosain/tuios) is my terminal multiplexer, and there are a few more like it:
[noctalia](https://github.com/noctalia-dev/noctalia) for my desktop session, pi-vim for my editor. One input is even
pinned to a raw commit hash. I pin these on purpose. They build things I use all day every day, so I'd rather build
a release someone actually tagged than whatever `main` happened to be when I last updated.

The problem is keeping up with those releases. Every time a new tag came out I had to notice it, edit the pin,
refresh `flake.lock`, build, push. It's not hard, but it's exactly the kind of busywork I eventually stop doing. So
I pointed [Renovate](https://docs.renovatebot.com/) at the repo. In this post I'll show you how I set it up.

## The Built-In Nix Manager

Renovate has a built-in `nix` manager, but it's still in beta (you opt in with `"nix": { "enabled": true }`) and
it's really about `flake.lock`. It can refresh the lock file and bump locked inputs. What it doesn't do is read the
URLs in `flake.nix`. To the built-in manager, `github:Gaurav-Gosain/tuios/v0.13.3` is just text. So a new release
could drop and Renovate would do nothing, because as far as it knows nothing in `flake.lock` changed.

That's fine for the floating inputs, which is most of them. For the release pins I needed something else: a
`customManagers` regex that teaches Renovate to read those URLs.

## The Base Config

A trimmed down version of my
[renovate.json5](https://gitlab.com/hmajid2301/nixicle/-/blob/cd651b6e6c2d50b25e0a24ffc861ed3a0725f734/renovate.json5)
looks like this:

```json5
{
  "$schema": "https://docs.renovatebot.com/renovate-schema.json",
  "extends": [
    "config:recommended",
    ":semanticCommits",
    ":dependencyDashboard"
  ],
  "nix": {
    "enabled": true
  },
  "lockFileMaintenance": {
    "enabled": true,
    "automerge": true,
    "commitMessageTopic": "Update flake.lock"
  }
}
```

`:semanticCommits` gives me merge request titles like `chore(deps): update dependency noctalia to v5.8.0`, and
`:dependencyDashboard` opens an issue that lists every dependency Renovate knows about, including the ones it's
ignoring and why. Handy for spotting a regex that quietly stopped matching.

`lockFileMaintenance` handles the floating inputs: Renovate regenerates `flake.lock`, opens one MR with all of them
refreshed, and automerges it once CI goes green. I also emptied the `schedule` arrays, so the bot does its checks on
every run instead of saving them for an overnight window.

This is more or less where the config started. I added the regex managers one at a time, each time I got annoyed
bumping a pin by hand.

## Tracking Release Pins

The interesting bit is the custom regex manager. The line it needs to match in `flake.nix` is:

```nix
tuios.url = "github:Gaurav-Gosain/tuios/v0.13.3";
```

And the manager that matches it:

```json5
{
  "customType": "regex",
  "description": "Track stable TUIOS releases in the source and generated flake",
  "managerFilePatterns": [
    "/^flake\\.nix$/",
    "/^modules/aspects/cli/multiplexers/tuios/default\\.nix$/"
  ],
  "matchStrings": [
    "(?:flake-file\\.inputs\\.)?tuios\\.url = \"github:Gaurav-Gosain/tuios/(?<currentValue>v[0-9]+\\.[0-9]+\\.[0-9]+)\";"
  ],
  "depNameTemplate": "tuios",
  "packageNameTemplate": "Gaurav-Gosain/tuios",
  "datasourceTemplate": "github-releases",
  "versioningTemplate": "semver"
}
```

When Renovate scans the repo it matches the regex, pulls the captured `v0.13.3` out as the current value, then asks
the `github-releases` datasource whether `Gaurav-Gosain/tuios` has a newer semver tag. If it does, Renovate edits
the text, same as it would edit a version in `package.json`.

Two things going on here:

- **Two files match.** My `flake.nix` is generated (it has a `DO-NOT-EDIT` header, regenerated with
  `nix run .#write-flake`) from `flake-file.inputs` declarations inside my modules. The pin for tuios lives in a
  module, and the generated flake echoes it. Renovate can't run the generator, so the regex matches both files,
  and the optional `flake-file.inputs.` prefix means one pattern covers both spellings. Both matches share a
  `depName`, so they land in the same MR and can't drift.
- **The version lives in a capture group.** Everything Renovate needs to know is either captured in the regex
  (`currentValue`) or templated below it (`depNameTemplate`, `packageNameTemplate`). The `datasourceTemplate` is
  what turns "a string in a file" into "a dependency Renovate can look up".

## Keeping `flake.lock` In Sync

Bumping the pin isn't enough on its own. `flake.lock` still references the old commit, so until I run
`nix flake update tuios` I'd build the old release anyway. Rather than leaving that as a manual step, each
upgrade rule carries a `postUpgradeTasks`:

```json5
{
  "matchManagers": ["custom.regex"],
  "matchDepNames": ["tuios"],
  "groupName": "tuios releases",
  "automerge": true,
  "postUpgradeTasks": {
    "commands": [
      "nix --extra-experimental-features 'nix-command flakes' flake update {{{depName}}}"
    ],
    "installTools": { "nix": {} },
    "fileFilters": ["flake.lock"],
    "executionMode": "branch"
  }
}
```

These commands run after Renovate has edited the pin but before it commits. The `{{{depName}}}` is Handlebars
templating, which expands to the input name (Renovate uses triple braces so the result isn't HTML-escaped).
`installTools` pulls Nix into the bot's container, and `fileFilters` means only `flake.lock` changes from the
command make it into the commit. `executionMode: "branch"` runs the command once per branch rather than once per
dependency.

The result is exactly the MR I'd have written by hand. When noctalia released v5.8.0, Renovate opened
`chore(deps): update dependency noctalia to v5.8.0`:

```diff
flake.lock                            | 16 ++++++++--------
flake.nix                             |  2 +-
modules/aspects/desktops/noctalia.nix |  2 +-
```

The pin in the module, the echo of it in the generated flake, and the refreshed lock entry, all in one diff.

## Automerge or Not

I don't want to review every MR, but I don't want to blindly automerge everything either:

- **Automerge with CI**: the noctalia-dev inputs (noctalia, noctalia-greeter, umbriel, luciole). Every release tag
  is pushed to their [binary cache](https://noctalia.cachix.org), so picking up a new release on my machines is
  mostly a download. TUIOS is the same deal, grouped as "tuios releases". These merge themselves, but only after
  my CI builds the hosts that use them and goes green.
- **Review by hand**: the pi extensions (pi-vim, pi-claude-code). I run these all day, every day, and there's no
  cache backing them, so I want to actually read the release notes and try them before they land. `pi-claude-code`
  is pinned to a commit hash rather than a tag, so its manager captures the 40-character digest against the
  `git-refs` datasource instead of a version, and Renovate offers the new hash whenever upstream moves.
- **Everything else**: the built-in `nix` manager updates are grouped, non-major bumps together and majors kept
  separate (`separateMultipleMajor`), so a nixpkgs major never rides in hidden behind a patch release.

## The CI Side

A Renovate MR builds each host config and pushes the results to my Attic cache, the same approach I wrote about
in [How I Setup My GitLab Runners With Nix](/posts/2026-12-15-how-i-setup-my-gitlab-runners-with-nix/). Builds are
gated on changes to `flake.nix` or `flake.lock`, so uninteresting MRs don't burn an hour of build time. If a build
fails, the automerge just doesn't happen and I look at it later. There's even a CI job that asks an LLM to try and
fix failed Renovate branches before I get to them.

The bot itself is self-hosted, running as a `renovate-bot` user against my
[Forgejo](https://forgejo.haseebmajid.dev/hmajid2301/nixicle) instance. A small script adds it as a collaborator
to every repo that has a Renovate config, so new repos get picked up for free. Self-hosting is also what makes
the `postUpgradeTasks` possible at all: hosted Renovate blocks arbitrary commands, and mine needs to run
`nix flake update`.

Now when a release drops, the whole thing happens while I'm doing something else: the pin gets bumped in both
files, the lock entry gets refreshed, my hosts get built, and the MR merges itself. My part is occasionally
glancing at the dependency dashboard. Less stuff to maintain manually, which I'm always a fan of. That's it!
Hopefully this helps if your flake inputs are pinned and you're tired of bumping them by hand.
