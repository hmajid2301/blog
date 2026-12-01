---
title: TIL - How to Log In to Self-Hosted Forgejo with fj
date: "2026-12-03"
canonicalURL: https://haseebmajid.dev/posts/2026-12-03-til-how-to-log-fj-into-self-hosted-forgejo
tags:
  - forgejo
  - oauth
series:
  - TIL
---

Recently I was moving my projects from GitLab to my self-hosted Forgejo instance. I wanted to use `fj` [^1] like
I use `glab` and `gh`, but `fj auth login` couldn't find a client ID for my instance.

I created an OAuth app in Forgejo, and that got the browser to open, but the login still failed.
Go to **Settings → Applications** in Forgejo and create an OAuth2 app with **Confidential Client**
unchecked. Set the redirect URI to `http://127.0.0.1:26218/` (including the trailing slash).

Then add your Forgejo hostname and the client ID to `~/.config/forgejo-cli/client_ids`:

```text
forgejo.example.com YOUR_CLIENT_ID
```

Then sign in:

```bash
fj auth login -H forgejo.example.com
```

> Use the hostname you open in your browser. In my setup `fj` was picking up the SSH host and port from my Git
> remote, so I had to pass `-H` explicitly.

I put the `client_ids` file in my Home Manager config. The client ID isn't a secret, so you can put it there
in plain text.

That's it!

[^1]: [Forgejo CLI repository](https://codeberg.org/forgejo-contrib/forgejo-cli)
