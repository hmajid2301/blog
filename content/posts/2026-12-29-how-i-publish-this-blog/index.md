---
title: How I Publish Posts to this Blog
date: "2026-12-29"
tags:
  - hugo
  - nix
  - blog
  - ci-cd
---

I [moved this blog from Gatsby to Hugo](/posts/2022-11-17-why-i-moved-from-gatsby-to-hugo-for-this-blog/) a few years
ago. This time I wanted to write about what happens after I open Neovim: how I check that a post looks right and get
it to go live without being at my laptop that day.

## One Folder per Post

Each post is an `index.md` in its own folder. Hugo calls that a page bundle. If I add a screenshot, it goes in
`images/` next to the Markdown, so I know where to find it when I come back to fix the post. Hugo builds the page,
updates the feeds and [generates the social card for me][og]. I used to run a separate command for that last bit 😅.

## Why Nix?

I run `task start_server` in the Nix dev shell. That shows drafts and future posts while I write. CI runs Hugo from
that same flake, so I don't have to remember which version I installed on my laptop.

## Forgejo Builds It, Fly Serves It

I self-host [Forgejo](https://forgejo.haseebmajid.dev/hmajid2301/blog) for the Git repo and use Forgejo Actions for CI.
The pull request build checks that Hugo can build without warnings. If I add the `preview` label, a separate job
builds a preview and uploads it to Fly. I can open it on my phone without changing the live site 📱.

Fly doesn't run Hugo. It runs Static Web Server with the files CI already built. The preview files live on a volume
in the same Fly app, so I can use the same domain for both. If I move hosts later, the blog itself is still just files.

The [talk pages](/talks/) are part of the Hugo build. That's where I put the write-ups and links to the decks.
The Slidev decks live in a [separate repo][slides-repo] and are published at
[slides.haseebmajid.dev](https://slides.haseebmajid.dev/), so I can update a deck without rebuilding the blog.
The old `/slides/` links redirect there so QR codes I've already shared still work.

A bit of a side note: I added a quiz to my [Go SIMD talk](/talks/go-simd/). In the live version, my slide clicks
open questions and people answer on their phones through Banter Bus. In the published deck, you can still go through
the questions and answers without needing a live quiz server. It was a fun excuse to reuse a bit of Banter Bus 😄.

## From This Draft to the Live Site

Take this post. I started it with `draft: true` and a date of 29 December. When I'm happy with it, I remove the draft
flag but keep the date. The Forgejo preview uses Hugo's `-F` flag, so it shows future posts, but not drafts.

If I merge before the 29th, the production build still leaves the post out. Forgejo schedules a build every day at
midnight UTC. Once the date has arrived, the next successful build and deploy will include it without another push.
That only controls what's on the site, by the way. The Git repo is public, so the Markdown is visible once I push it.

After a deploy CI checks `/version.txt` to see which commit Fly is serving. For this post I'd check the actual page
too. The commit can be the same before and after the 29th, but the post only shows up after the date 🤷.

The idea for writing this down came from [How I Publish This Website](https://マリウス.com/how-i-publish-this-website/).

[og]: /posts/2026-11-17-how-i-generate-open-graph-images-with-hugo/
[slides-repo]: https://forgejo.haseebmajid.dev/hmajid2301/slides
