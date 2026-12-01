#!/bin/sh
set -eu

cd "$(dirname "$0")"

step() {
  printf '==> %s\n' "$1"
}

step "Checking installed Ruby gems"
if ! bundle check >/dev/null 2>&1; then
  echo "Ruby gems are not installed. Run ./setup.sh first." >&2
  exit 1
fi

step "Cleaning output directory"
rm -rf output
mkdir -p output

step "Building index page"
bundle exec asciidoctor -v -D output -o index.html index.adoc

step "Building CV"
bundle exec asciidoctor-pdf -v --theme cv/themes/cv.yml -D output -o pmkovar.pdf cv/pmkovar.adoc

step "Build complete: output/index.html and output/pmkovar.pdf"
