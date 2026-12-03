#!/bin/bash
# Builds the site into public/, which the Dockerfile copies into the image.
# JEKYLL_ENV depends on the branch being built (GITHUB_REF_NAME in GitHub Actions).
# (This replaces _bin/deploy.sh, which also copied the site to the old OVH hosting.)
set -euo pipefail

case "${GITHUB_REF_NAME:-}" in
  main)    export JEKYLL_ENV=production ;;
  staging) export JEKYLL_ENV=staging ;;
  *)       export JEKYLL_ENV=development ;;
esac

echo "Building with JEKYLL_ENV=$JEKYLL_ENV"
bundle exec jekyll build -d public
