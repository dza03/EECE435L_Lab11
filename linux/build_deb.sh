#!/usr/bin/env bash
# EECE 435L - Lab 11: build helloworld_Dina_AbiAkar.deb
# Run from the linux/ folder:  bash build_deb.sh
set -euo pipefail

cd "$(dirname "$0")"
PKG=helloworld_Dina_AbiAkar

echo "==> 1. Compiling helloworld.c"
gcc -Wall -O2 -o helloworld helloworld.c

echo "==> 2. Creating the package directory structure"
rm -rf "$PKG"
mkdir -p "$PKG/DEBIAN"
mkdir -p "$PKG/usr/local/bin"
mkdir -p "$PKG/usr/share/doc/helloworld"

echo "==> 3. Copying the binary, README and user guide"
install -m 0755 helloworld             "$PKG/usr/local/bin/helloworld"
install -m 0644 ../README.md           "$PKG/usr/share/doc/helloworld/README.md"
install -m 0644 ../docs/user_guide.txt "$PKG/usr/share/doc/helloworld/user_guide.txt"

echo "==> 4. Adding the control file"
install -m 0644 control "$PKG/DEBIAN/control"

echo "==> 5. Building the .deb"
dpkg-deb --root-owner-group -b "$PKG"

echo "==> Done:"
ls -l "$PKG.deb"
dpkg-deb -I "$PKG.deb"
dpkg-deb -c "$PKG.deb"
