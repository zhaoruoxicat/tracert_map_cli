#!/bin/sh
set -eu

cd "$(dirname "$0")"
version=1.0.0
staging=$(mktemp -d)
trap 'rm -rf "$staging"' EXIT
install -d -m 0755 "$staging/DEBIAN" "$staging/usr/bin" "$staging/usr/share/doc/tracertmap" dist
find "$staging" -type d -exec chmod 0755 {} +
install -m 0755 tracertmap "$staging/usr/bin/tracertmap"
install -m 0644 README.md "$staging/usr/share/doc/tracertmap/README.md"

cat > "$staging/DEBIAN/control" <<EOF
Package: tracertmap
Version: $version
Section: net
Priority: optional
Architecture: all
Depends: python3 (>= 3.9), traceroute, ca-certificates
Maintainer: Tracertmap contributors
Description: Display traceroute hops and IP geolocation
 Shows numeric hop addresses, round-trip times and GeoIP results in a terminal.
EOF

dpkg-deb --root-owner-group --build "$staging" "dist/tracertmap_${version}_all.deb"
