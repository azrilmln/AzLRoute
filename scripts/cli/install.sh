#!/bin/sh
set -eu
umask 077
case "$(uname -s)" in Linux|Darwin) ;; *) echo "Requires Linux or macOS" >&2; exit 1;; esac
if ! node -e 'process.exit([24,25,26].includes(Number(process.versions.node.split(".")[0])) ? 0 : 1)' 2>/dev/null; then
  echo "Install Node.js 24 LTS first." >&2
  exit 1
fi
dest="$HOME/.local/bin"
mkdir -p "$dest"
tmp=$(mktemp "$dest/.azlway.XXXXXXXX")
trap 'rm -f "$tmp"' EXIT
trap 'exit 1' HUP INT TERM
if [ "$#" = 1 ]; then
  cat "$1" > "$tmp"
else
  curl --proto '=https' --proto-redir '=https' -fsSL --retry 3 https://github.com/azrilmln/AzLRoute/releases/download/v1.3.6/azlway.cjs -o "$tmp"
fi
node -e 'const fs=require("node:fs"), c=require("node:crypto");
if (c.createHash("sha256").update(fs.readFileSync(process.argv[1])).digest("hex") !== "c16660d0da2ff0e8912c05b6b4a869b57f7a3c57e6dfc51da60d58e610407a8e") throw Error("Invalid AzLRoute checksum");' "$tmp"
if [ -e "$dest/azlway" ] && ! cmp -s "$tmp" "$dest/azlway"; then
  node -e 'const fs=require("node:fs"), c=require("node:crypto");
if(c.createHash("sha256").update(fs.readFileSync(process.argv[1])).digest("hex")!=="56cbdc335c28ba731b6fa391de8c2d04098ad82eb935e3bc1ffb22e20c8db0c2") throw Error("Unrecognized local launcher")' "$dest/azlway"
fi
chmod 700 "$tmp"
node "$tmp" --setup
mv -f "$tmp" "$dest/azlway"
echo "Ready. Run $dest/azlway"
