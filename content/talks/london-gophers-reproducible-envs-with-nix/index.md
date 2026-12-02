---
title: "Using Nix to create reproducible Go development environments"
date: 2024-11-20
tags:
  - go
  - nix
conference: "London Gophers"
ShowToc: false
ShowReadingTime: false
ShowWordCount: false
hideMeta: false
hideSummary: true
---

## Takeaways

- Put a Go project's development tools in `flake.nix` and commit `flake.lock` so someone opening the repo later can
  start from the same package inputs.
- A Nix dev shell gives you project-specific tools without moving your editor into a container. A dev container is
  still worth considering when the container environment itself is part of what you need to share.

## Further reading

- [The GoLab version](../go-labs-reproducible-envs-with-nix/) has a recording and shows how to reuse the shell in CI.

## Resources

- [Abstract](https://www.meetup.com/londongophers/events/303598426/)
- [Slides](https://slides.haseebmajid.dev/reproducible-envs-with-nix/2024-11-20-london-gophers/)
- [PDF](https://slides.haseebmajid.dev/reproducible-envs-with-nix/2024-11-20-london-gophers/slides.pdf)

## Photo from conference

![Talk](images/1.jpg)
![Talk2](images/2.jpg)
![Talk3](images/3.jpg)
