---
title: "What I learnt building a web app with Go and HTMX"
date: 2026-08-12
tags:
  - go
  - htmx
conference: "GopherCon UK"
ShowToc: false
ShowReadingTime: false
ShowWordCount: false
hideMeta: false
hideSummary: true
---

Lessons from building web apps with Go and HTMX, using Banter Bus and LettuceGo
as examples. I show how HTML attributes and server-rendered fragments handle
interactions while keeping application state on the backend.

## Takeaways

- Use server-rendered fragments when an interaction needs fresh data. For UI that doesn't need the server, keep it
  local; the slides show where AlpineJS fits alongside HTMX.
- This isn't an all-or-nothing choice. If an interaction needs a lot of client-side state or needs to work offline,
  returning server-rendered HTML for every update may not be the best fit.

## Further reading

- [Setting a dynamic URL with HTMX and AlpineJS](/posts/2025-04-29-til-set-dynamic-url-with-htmx-and-alpinejs/) is a
  small example of the two libraries working together.
- [The GoLab version](../go-labs-htmx-go-web-app/) spends more time on how Banter Bus handles multiplayer updates.

## Resources

- [Slides](https://slides.haseebmajid.dev/htmx-go-web-app/2026-08-12-gophercon-uk/)
- [PDF](https://slides.haseebmajid.dev/htmx-go-web-app/2026-08-12-gophercon-uk/slides.pdf)
- [Recording](https://www.youtube.com/watch?v=lZ4EPkIngRc)

{{< youtube id="lZ4EPkIngRc" >}}

## Photo from conference

{{< figure src="images/1Q2A7432.webp" alt="GopherCon conference photo" >}}

{{< figure src="images/1Q2A7438.webp" alt="GopherCon conference photo" >}}
