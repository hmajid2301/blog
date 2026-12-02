---
title: LettuceGo
layout: project-companion
description: A gardening app I’m building in Go. It’s also where I tried letting Postgres enforce who can see or change a plant, instead of repeating the same ownership check in every query.
resources:
  - kind: Read
    title: How I implemented authorization with Postgres RLS
    page: /posts/2026-08-15-how-i-implemented-authorization-in-my-go-app-with-rls-postgres
    description: The old query, what changed, and how I pass the user’s identity into a database transaction.
  - kind: Watch
    title: What I learnt building a web app with Go and HTMX
    page: /talks/gophercon-htmx-go-web-app
    description: The GopherCon UK talk uses LettuceGo and Banter Bus to show how Go handlers return fragments of HTML.
---

## Start with the problem

Listing your plants should never return someone else’s. I used to add `WHERE user_id = $1` to each query. With
row-level security, Postgres can apply the ownership rule even when the query doesn’t repeat it.
