---
title: "Using Nix to create reproducible Go development environments"
date: 2024-11-13
tags:
  - go
  - nix
conference: "GoLab"
ShowToc: false
ShowReadingTime: false
ShowWordCount: false
hideMeta: false
hideSummary: true
---

How I use Nix to give Go projects consistent, reproducible development
environments. Starting with the basics of Nix, I show how to pin development tools
so a project still works when another developer opens it or returns to it later.

## Takeaways

- Put Go, mock generators and other command-line tools in a dev shell. That gives the project a toolchain without
  relying on whichever version a developer last installed globally.
- Run a CI job through the same shell with `nix develop -c`. When a tool changes, the lockfile gives you one change
  to review for both CI and local development.

## Further reading

- [Setting up a Go dev shell with Nix flakes](/posts/2023-10-26-how-to-setup-a-go-development-shell-with-nix-flakes/)
  walks through the files needed to try this in your own repo.
- [The London Gophers version](../london-gophers-reproducible-envs-with-nix/) focuses on the local setup and how it
  compares with dev containers.

## Resources

- [Abstract](https://golab.io/talks/using-nix-to-create-reproducible-go-development-environments)
- [Example Project](https://gitlab.com/hmajid2301/banterbus)
- [Slides](https://slides.haseebmajid.dev/reproducible-envs-with-nix/2024-11-13-golab/)
- [PDF](https://slides.haseebmajid.dev/reproducible-envs-with-nix/2024-11-13-golab/slides.pdf)
- [Recording](https://www.youtube.com/watch?v=bdGfn_ihHOk)

{{< youtube id="bdGfn_ihHOk" >}}

## Photo from conference

![Talk](images/1.jpeg)
![Talk2](images/2.jpeg)
![Talk3](images/3.jpeg)
