#!/bin/sh
set -eu

cd "$(dirname "$0")"

step() {
  printf '==> %s\n' "$1"
}

step "Checking for Ruby"
if ! command -v ruby >/dev/null 2>&1; then
  echo "Ruby is required (>= 3.2)." >&2
  exit 1
fi

step "Checking for Bundler"
if ! command -v bundle >/dev/null 2>&1; then
  echo "Bundler is required." >&2
  exit 1
fi

step "Configuring Bundler to install gems into vendor/bundle"
bundle config set --local path vendor/bundle

step "Installing Ruby gems"
bundle install

step "Setup complete. Run ./build.sh to build index page and CV."
