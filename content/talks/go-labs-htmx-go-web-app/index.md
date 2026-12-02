---
title: "What I learnt building a web app with Go and HTMX"
date: 2025-10-06
tags:
  - go
  - htmx
conference: "GoLab"
ShowToc: false
ShowReadingTime: false
ShowWordCount: false
hideMeta: false
hideSummary: true
---

Lessons from building Banter Bus with Go, Postgres, Templ and HTMX. I walk through
how HTMX updates a page with server-rendered HTML, and what keeping application
state on the backend means for the way I build web apps.

## Takeaways

- An HTMX interaction can be a regular Go handler that returns just the Templ fragment it needs to replace. The
  handler can read the current game state from the backend instead of asking the browser to keep another copy.
- A multiplayer game still needs a way to notify the other players. The talk covers WebSockets for those updates,
  alongside ordinary request-and-response interactions.

## Further reading

- [Why I built Banter Bus with Go, HTMX and Postgres](/posts/2025-05-03-why-i-build-a-web-app-with-htmx-go-postgres/)
  goes into the stack choices behind the talk.
- [The GopherCon UK version](../gophercon-htmx-go-web-app/) adds a second example app, LettuceGo.

## Resources

- [Slides](https://slides.haseebmajid.dev/htmx-go-web-app/2025-10-06-golab/)
- [PDF](https://slides.haseebmajid.dev/htmx-go-web-app/2025-10-06-golab/slides.pdf)
- [Recording](https://www.youtube.com/watch?v=dKWgb4P9Rng)

{{< youtube id="dKWgb4P9Rng" >}}
