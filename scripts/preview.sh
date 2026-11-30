#!/usr/bin/env bash
set -euo pipefail

app=haseebmajid-sites
root=/srv/blog/preview

wake() {
  for _ in $(seq 1 12); do
    curl -fsS -o /dev/null "https://$app.fly.dev/health" || true
    flyctl ssh console -a "$app" -C true >/dev/null 2>&1 && return 0
    sleep 5
  done
  echo "machine for $app did not come up" >&2
  return 1
}

remote() {
  flyctl ssh console -a "$app" -C "sh -c '$1'"
}

slug() {
  [[ $1 =~ ^[0-9]+$ ]] || {
    echo "invalid PR number: $1" >&2
    exit 1
  }
  echo "pr-$1"
}

case ${1:-} in
publish)
  s=$(slug "$2")
  test -s "$3/index.html"
  for attempt in 1 2 3; do
    wake
    tar -C "$3" -czf - . | remote "set -e; rm -fr $root/.new-$s; mkdir -p $root/.new-$s; tar -xzf - -C $root/.new-$s; rm -fr $root/$s; mv $root/.new-$s $root/$s" && exit 0
    echo "upload attempt $attempt failed" >&2
    sleep 30
  done
  exit 1
  ;;
remove)
  s=$(slug "$2")
  wake
  remote "rm -fr $root/$s $root/.new-$s"
  ;;
prune)
  [[ $2 =~ ^[0-9]+$ ]]
  wake
  remote "find $root -mindepth 1 -maxdepth 1 -type d -name \"pr-*\" -mtime +$2 -print -exec rm -fr {} \;"
  ;;
*)
  echo "usage: preview.sh publish <pr> <dir> | remove <pr> | prune <days>" >&2
  exit 2
  ;;
esac
