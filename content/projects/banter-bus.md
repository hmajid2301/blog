---
title: Banter Bus
layout: project-companion
description: A multiplayer party game for the browser, built with Go, HTMX, and Postgres. The project is paused, but it’s still a useful example of building a real-time app with server-rendered HTML.
resources:
  - kind: Read
    title: Why I built a web app with HTMX, Go, and Postgres
    page: /posts/2025-05-03-why-i-build-a-web-app-with-htmx-go-postgres
    description: Why I picked this stack and where a WebSocket-based game differs from a typical web app.
  - kind: Watch
    title: What I learnt building a web app with Go and HTMX
    page: /talks/gophercon-htmx-go-web-app
    description: How I used HTMX and server-rendered fragments in Banter Bus and LettuceGo.
---

## Start with the problem

When one player makes a move, everyone else needs to see the new game state. I used WebSockets to send updates while
keeping game state and HTML rendering on the server.
