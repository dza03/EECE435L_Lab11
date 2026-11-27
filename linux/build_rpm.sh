#!/usr/bin/env bash
# EECE 435L - Lab 11 (optional part): build helloworld-1.0-1.<dist>.x86_64.rpm
# Run from the linux/ folder on Fedora/CentOS:  bash build_rpm.sh
set -euo pipefail

cd "$(dirname "$0")"
NAME=helloworld
VERSION=1.0

echo "==> 1. Creating the rpmbuild tree"
mkdir -p ~/rpmbuild/{BUILD,RPMS,SOURCES,SPECS,SRPMS}

echo "==> 2. Packing the sources into ~/rpmbuild/SOURCES/$NAME-$VERSION.tar.gz"
STAGE=$(mktemp -d)
mkdir -p "$STAGE/$NAME-$VERSION"
cp helloworld.c ../README.md ../docs/user_guide.txt "$STAGE/$NAME-$VERSION/"
tar -czf ~/rpmbuild/SOURCES/$NAME-$VERSION.tar.gz -C "$STAGE" "$NAME-$VERSION"
rm -rf "$STAGE"

echo "==> 3. Copying the SPEC file"
cp helloworld.spec ~/rpmbuild/SPECS/

echo "==> 4. Building (binary + source RPM)"
rpmbuild -ba ~/rpmbuild/SPECS/helloworld.spec

echo "==> Done:"
ls -l ~/rpmbuild/RPMS/*/ ~/rpmbuild/SRPMS/
