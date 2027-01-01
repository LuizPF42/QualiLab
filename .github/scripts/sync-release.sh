#!/usr/bin/env bash
# The `stable` release keeps ONE address always current (releases/download/stable/index.html) and NEVER deletes a file:
# GitHub counts the downloads per file, and `gh release upload --clobber` deletes and sends again, which set the count
# back to zero on every version. Here the file of the version that leaves is RENAMED (qualilab-1.4.116.html), which keeps
# its count, and the new one goes in beside it.
#   usage: GITHUB_REPOSITORY=owner/repo bash .github/scripts/sync-release.sh docs/index.html
set -euo pipefail
FILE="$1"; REPO="$GITHUB_REPOSITORY"; TAG="${RELEASE_TAG:-stable}"
new="sha256:$(sha256sum "$FILE" | cut -d' ' -f1)"
rel="$(gh api "repos/$REPO/releases/tags/$TAG")"
id="$(jq -r '[.assets[]|select(.name=="index.html")][0].id // empty' <<<"$rel")"
if [ -n "$id" ]; then
  if [ "$(jq -r --argjson i "$id" '.assets[]|select(.id==$i)|.digest // ""' <<<"$rel")" = "$new" ]; then
    echo "index.html is already this file: nothing to send"; exit 0
  fi
  # the version of the file that leaves is the one the text of the release says
  old="$(jq -r '.body // ""' <<<"$rel" | grep -m1 -oE 'Versão atual: [0-9]+(\.[0-9]+)+' | grep -oE '[0-9]+(\.[0-9]+)+' || true)"
  name="qualilab-${old:-anterior}.html"
  # the same version published twice: the number of the file tells them apart
  if jq -e --arg n "$name" 'any(.assets[]; .name==$n)' <<<"$rel" >/dev/null; then name="qualilab-${old:-anterior}-$id.html"; fi
  gh api -X PATCH "repos/$REPO/releases/assets/$id" -f name="$name" --silent
  echo "kept, with its count: $name"
fi
# no --clobber. If it fails, the old file takes its name back: the address never stays empty
if ! gh release upload "$TAG" "$FILE" --repo "$REPO"; then
  if [ -n "$id" ]; then gh api -X PATCH "repos/$REPO/releases/assets/$id" -f name=index.html --silent; fi
  echo "::error::the new index.html was not sent, and the previous one is back in its place"; exit 1
fi
echo "sent: index.html"
