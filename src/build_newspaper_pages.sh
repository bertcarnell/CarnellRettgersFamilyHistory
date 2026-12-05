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
#     src/build_newspaper_pages.sh
set -euo pipefail

SAXON_VERSION="${SAXON_VERSION:-12.5}"
XMLRESOLVER_VERSION="${XMLRESOLVER_VERSION:-5.2.2}"
DOCS="docs"
# Pages built by this script (each needs <name>.xml, <name>.xsd and <name>.xsl in docs/)
ALL_PAGES=(
  NewspaperArticles
)

cd "$(dirname "$0")/.."

if [ "$#" -gt 0 ]; then
  PAGES=("$@")
else
  PAGES=("${ALL_PAGES[@]}")
fi

# Validate everything first so no page is rebuilt from invalid XML
for NAME in "${PAGES[@]}"; do
  echo "Validating ${DOCS}/${NAME}.xml against ${DOCS}/${NAME}.xsd"
  xmllint --noout --schema "${DOCS}/${NAME}.xsd" "${DOCS}/${NAME}.xml"
done

if [ -z "${SAXON_JAR:-}" ]; then
  mkdir -p .saxon
  SAXON_JAR=".saxon/Saxon-HE-${SAXON_VERSION}.jar"
  RESOLVER_JAR=".saxon/xmlresolver-${XMLRESOLVER_VERSION}.jar"
  MAVEN="https://repo1.maven.org/maven2"
  [ -f "$SAXON_JAR" ] || curl -sSfL --retry 4 -o "$SAXON_JAR" \
    "${MAVEN}/net/sf/saxon/Saxon-HE/${SAXON_VERSION}/Saxon-HE-${SAXON_VERSION}.jar"
  [ -f "$RESOLVER_JAR" ] || curl -sSfL --retry 4 -o "$RESOLVER_JAR" \
    "${MAVEN}/org/xmlresolver/xmlresolver/${XMLRESOLVER_VERSION}/xmlresolver-${XMLRESOLVER_VERSION}.jar"
  CLASSPATH="${SAXON_JAR}:${RESOLVER_JAR}"
else
  CLASSPATH="${SAXON_JAR}"
fi

for NAME in "${PAGES[@]}"; do
  echo "Transforming with Saxon-HE ${SAXON_VERSION} -> ${DOCS}/${NAME}.html"
  java -cp "$CLASSPATH" net.sf.saxon.Transform \
    -s:"${DOCS}/${NAME}.xml" \
    -xsl:"${DOCS}/${NAME}.xsl" \
    -o:"${DOCS}/${NAME}.html"
done

java -cp "$CLASSPATH" net.sf.saxon.Transform \
	-s:"${DOCS}/NewspaperArticles.xml" \
	-xsl:"${DOCS}/GermanArticles.xsl" \
	-o:"${DOCS}/GermanArticles.html"

echo "Done."
