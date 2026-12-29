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
  curl --proto '=https' --proto-redir '=https' -fsSL --retry 3 https://github.com/azrilmln/AzLRoute/releases/download/v1.3.3/azlway.cjs -o "$tmp"
fi
node -e 'const fs=require("node:fs"), c=require("node:crypto");
if (c.createHash("sha256").update(fs.readFileSync(process.argv[1])).digest("hex") !== "e585579958d1b3849ff4a0a3b300db99270c3be3c9583d07a0150c97c590e78f") throw Error("Invalid AzLRoute checksum");' "$tmp"
if [ -e "$dest/azlway" ] && ! cmp -s "$tmp" "$dest/azlway"; then
  node -e 'const fs=require("node:fs"), c=require("node:crypto");
if(c.createHash("sha256").update(fs.readFileSync(process.argv[1])).digest("hex")!=="708d01ad1254c229a372dd18bff0043d22512b8ed4ef68a9e6954b3e95e7b24e") throw Error("Unrecognized local launcher")' "$dest/azlway"
fi
chmod 700 "$tmp"
node "$tmp" --setup
mv -f "$tmp" "$dest/azlway"
echo "Ready. Run $dest/azlway"
