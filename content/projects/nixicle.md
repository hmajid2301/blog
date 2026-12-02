---
title: Nixicle
layout: project-companion
description: The NixOS and Home Manager configuration for my machines and homelab. It describes what should be installed and which services should run on each machine.
resources:
  - kind: Read
    title: My NixOS dotfiles explained
    page: /posts/2023-09-12-how-i-configure-nixos-as-part-of-my-development-workflow
    description: How I organize a NixOS configuration and share settings between machines.
  - kind: Deploy
    title: How I deploy to my Nix homelab from CI
    page: /posts/2025-07-10-how-to-use-tailscale-gitlab-ci-to-deploy-to-our-nix-homelab
    description: How I use GitLab CI and Tailscale to push configuration changes to the servers.
---

## Start with the problem

I wanted to be able to rebuild a machine without walking through a list of manual setup steps. With Nixicle, I can
see what my laptop and servers share, what’s specific to each host, and what changed between rebuilds.
