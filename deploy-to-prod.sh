#!/bin/bash

git checkout prd
git merge stg --no-ff
TAG_NAME="prd-$(date +'%Y%m%d-%H%M%S')"
git tag -a "$TAG_NAME" -m "Deploy to production at $(date)"
git push origin prd
git push origin "$TAG_NAME"
git checkout stg

echo "Done! Tag: $TAG_NAME"
