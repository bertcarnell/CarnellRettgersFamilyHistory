#!/usr/bin/env bash
# Copyright (c) 2026 Robert Carnell
#
# Validate docs/NewspaperArticles.xml against docs/NewspaperArticles.xsd and
# build the static pages docs/NewspaperArticles.html and docs/GermanArticles.html
# with Saxon-HE.  Browsers no longer reliably support client-side XSLT, so the
# XSL transforms are applied here at build time instead.
#
# Requirements:
#   - xmllint (Debian/Ubuntu package: libxml2-utils) for XSD validation
#   - Java 11+ and the Saxon-HE jar (plus its xmlresolver dependency)
#
# Usage:
#   SAXON_CLASSPATH=/path/Saxon-HE-12.5.jar:/path/xmlresolver-5.2.2.jar \
#     src/build_newspaper_pages.sh [repository_path]

set -euo pipefail

REPO="${1:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
DOCS="${REPO}/docs"
XML="${DOCS}/NewspaperArticles.xml"
XSD="${DOCS}/NewspaperArticles.xsd"

if [[ -z "${SAXON_CLASSPATH:-}" ]]; then
  echo "ERROR: set SAXON_CLASSPATH to the Saxon-HE jar (and xmlresolver jar)" >&2
  exit 1
fi

echo "Validating ${XML} against ${XSD}"
xmllint --noout --schema "${XSD}" "${XML}"

transform() {
  local xsl="$1" out="$2"
  echo "Building ${out} from ${xsl}"
  java -cp "${SAXON_CLASSPATH}" net.sf.saxon.Transform \
    -s:"${XML}" -xsl:"${xsl}" -o:"${out}"
}

transform "${DOCS}/NewspaperArticles.xsl" "${DOCS}/NewspaperArticles.html"
transform "${DOCS}/GermanArticles.xsl"    "${DOCS}/GermanArticles.html"

echo "Done"
