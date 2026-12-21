---
title: How I Auto-Sync My Atuin History to Fish History
date: "2026-12-22"
tags:
  - nix
  - atuin
  - fish
  - nixicle
---

Three years ago I wrote about [How Can You Export Your Atuin History to Fish
History?](/posts/2023-11-05-how-can-you-export-your-atuin-history-to-fish-history/).
Back then the answer was a small Go program that read Atuin's SQLite database directly and appended
every command to `fish_history`. It worked, but you had to remember to run it, it reached into Atuin's
database behind its back, and since it appended, running it twice gave you every command twice.

I've finally replaced it. Atuin has had a `history list` command with a configurable `--format` since
[v18](https://blog.atuin.sh/release-v18/), and that turns out to be all we need. The Go tool is gone,
and in its place is a shell one-liner and a small fish function that keeps my fish history in sync
every five minutes, automatically.

## Background

[Atuin](https://atuin.sh/) syncs my shell history between all my machines, encrypted, and I've written
about [setting it up with Nix](/posts/2023-08-12-how-sync-your-shell-history-with-atuin-in-nix/) and
[self-hosting the server](/posts/2023-08-16-how-self-host-your-own-atuin-server/) before. The catch is
that fish's autosuggestions, the grey text that completes what you're typing, only read fish's own
history file, `~/.local/share/fish/fish_history`. So on a fresh machine Atuin syncs its history fine,
but fish still suggests nothing.

Atuin integrates with autosuggestions natively on zsh, where it hooks
[zsh-autosuggestions](https://docs.atuin.sh/latest/integrations/#zsh-autosuggestions) to query Atuin
directly, and bash can get the same through ble.sh. Fish doesn't have a hook for custom suggestion
sources
([fish-shell#2186](https://github.com/fish-shell/fish-shell/issues/2186),
[fish-shell#11257](https://github.com/fish-shell/fish-shell/issues/11257)), and the equivalent feature
request on Atuin's side is still open
([#816](https://github.com/atuinsh/atuin/issues/816)). So until one of those lands, the workaround is
the same as in the old post: get Atuin's history into fish's history file. It's just much easier now.

## The New Way

The whole export is this pipeline:

```bash
atuin history list --print0 --format '{command}' \
  | sed -z 's/\n/\\n/g' \
  | tr '\0' '\n' \
  | tac | awk '!seen[$0]++' | tac \
  | sed 's/^/- cmd: /'
```

Stage by stage:

- **`atuin history list --format '{command}'`**: prints every entry in my history, oldest first,
  newest last, with `--format` deciding what each line looks like. `--print0` terminates each command
  with a NUL instead, so commands that span multiple lines survive the trip as one record.
- **`sed -z 's/\n/\\n/g'`**: `fish_history` is a line-based, YAML-ish file, so the newlines inside
  multi-line commands have to become a literal `\n`. `sed -z` treats NUL-delimited records as lines,
  so it escapes the embedded newlines without splitting the command up.
- **`tr '\0' '\n'`**: now that multi-line commands are safe on a single line, the NULs become
  newlines, one command per line.
- **`tac | awk '!seen[$0]++' | tac`**: dedupe. The list is oldest first, so flip it, have awk keep
  the first copy it sees of each command, which is the newest one, and flip back. The order survives,
  so the file ends chronological, newest at the bottom, same as fish's own appends. For me this takes
  about 186,000 history entries down to 33,000 unique commands.
- **`sed 's/^/- cmd: /'`**: prefix each entry with the key `fish_history` actually uses. The old Go
  tool also wrote a `when:` timestamp on each entry, I skip those, fish parses the file fine without
  them.

## Making It Automatic

That one-liner on its own is still something you have to remember to run, which is the part I always
forgot. So it's wrapped in a fish function that lives in `conf.d` and runs whenever the prompt is
drawn:

```fish {file="~/.config/fish/conf.d/atuin-history-sync.fish"}
function __atuin_sync_fish_history --on-event fish_prompt
  command -q atuin; or return
  set -l dir $HOME/.local/share/fish
  set -q XDG_DATA_HOME; and set dir $XDG_DATA_HOME/fish
  set -l now (date +%s)
  set -l stamp $dir/.atuin_sync.stamp
  if not test -f $stamp; or test (math $now - (date -r $stamp +%s)) -ge 300
    begin
      set -l tmp (mktemp $dir/.fish_history.XXXXXX)
      atuin history list --print0 --format '{command}' | sed -z 's/\n/\\n/g' | tr '\0' '\n' | tac | awk '!seen[$0]++' | tac | sed 's/^/- cmd: /' >$tmp
      and test -s $tmp
      and mv -f $tmp $dir/fish_history
      and touch $stamp
      or rm -f $tmp
    end >/dev/null 2>&1 &
    disown 2>/dev/null
  end
  if not set -q __atuin_history_merge_at; or test (math $now - $__atuin_history_merge_at) -ge 300
    set -g __atuin_history_merge_at $now
    history merge
  end
end
```

A few things going on here:

- **No cron, no systemd timer.** It rides along on `fish_prompt`, and a stamp file next to
  `fish_history` throttles it to once every five minutes, so the prompt event is just the trigger,
  not the rate.
- **It never blocks the prompt.** The pipeline runs backgrounded and discarded (`&` plus `disown`),
  so fish never waits on it, and if it fails, nothing spams my terminal.
- **The swap is atomic.** It writes to a `mktemp` in the same directory, only moves it over
  `fish_history` once it's proven non-empty, so fish never reads a half-written file, and a failed
  sync never wipes my history. It just cleans up its temp file.
- **`history merge`.** Fish keeps history in memory per session, so without this the new file would
  only show up in new terminals. `history merge` folds the rewritten file into the running session,
  also throttled to every five minutes.

Fish still writes its own session history to disk on exit, that's fine. Atuin captures everything
anyway, so on the next sync the file gets rebuilt from Atuin, which is the source of truth, and the
dedupe folds fish's copies back in.

## The Nix Version

In [nixicle](https://forgejo.haseebmajid.dev/hmajid2301/nixicle) this is just another fish plugin,
a trimmed version looks like:

```nix {file="modules/aspects/cli/shells/fish.nix"}
{
  name = "atuin-history-sync";
  src = pkgs.writeTextDir "conf.d/atuin-history-sync.fish" ''
    # ...the function from above
  '';
}
```

Home Manager installs it as a plugin, fish sources it at startup, done.
[My config here](https://forgejo.haseebmajid.dev/hmajid2301/nixicle/src/branch/main/modules/aspects/cli/shells/fish.nix).

The nice part, compared to the old Go tool, is that this only talks to Atuin's public CLI. If Atuin
ever changes something, it fails loudly in a pipeline I can read, rather than silently drift as its
SQLite schema moves under a compiled binary. Less stuff to maintain, which I'm always a fan of.

That's it! Now every machine I sync Atuin to gets working autosuggestions within five minutes of
opening a shell, and I never have to think about it.
