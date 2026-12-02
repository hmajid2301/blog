---
title: "Reproducible & Ephemeral Development Environments with Nix"
date: 2024-04-25
tags:
  - nix
conference: "Conf42 Golang"
ShowToc: false
ShowReadingTime: false
ShowWordCount: false
hideMeta: false
hideSummary: true
---

An introduction to using Nix for reproducible, short-lived Go development
environments. I show how declaring tools and their versions helps keep local
setups and CI consistent, without relying on what happens to be installed on a
machine.

## Takeaways

- Use `direnv` to load the Go tools when you enter the project and drop them when you leave. You can switch projects
  without reinstalling a different version of the linter into a global bin directory.
- Pin the tools that run locally, in Git hooks and in CI. A shared lockfile makes a version mismatch one less thing
  to rule out when a check works locally and fails in CI.

## Further reading

- [Nix dev shells vs Docker images in GitLab CI](/posts/2026-11-26-nix-dev-shell-vs-docker-image-on-gitlab-ci/) is a
  follow-up on when using a dev shell for CI makes sense.
- [The GoLab version](../go-labs-reproducible-envs-with-nix/) uses Banter Bus as the example project.

## Resources

- [Abstract](https://www.conf42.com/Golang_2024_Haseeb_Majid_using_nix_reproducible)
- [Example Project](https://gitlab.com/hmajid2301/optinix)
- [Slides](https://slides.haseebmajid.dev/reproducible-envs-with-nix/2024-04-25-conf42-golang/)
- [PDF](https://slides.haseebmajid.dev/reproducible-envs-with-nix/2024-04-25-conf42-golang/slides.pdf)
- [Recording](https://www.youtube.com/watch?v=HcNXlC1bjvI)

{{< youtube id="HcNXlC1bjvI" >}}
