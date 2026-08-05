#!/bin/bash

git checkout stg
git merge dev --no-ff
TAG_NAME="stg-$(date +'%Y%m%d-%H%M%S')"
git tag -a "$TAG_NAME" -m "Deploy at $(date)"
git push origin stg
git push origin "$TAG_NAME"
git checkout dev

echo "Done! Tag: $TAG_NAME"
