#!/usr/bin/env bash
set -euo pipefail
export GNUPGHOME
GNUPGHOME=$(mktemp -d)
trap 'rm -rf "$GNUPGHOME"' EXIT
gpg --batch --import
key=B2F4F81D6016FD11D19635D20951ED0E4736955D
cd public
pkg=$(echo x86_64/*.rpm)
rpmsign --define "_gpg_name $key" --define "__gpg /usr/bin/gpg" --addsign "$pkg"
rpmkeys --dbpath "$GNUPGHOME/rpmdb" --import heronite.asc
rpmkeys --dbpath "$GNUPGHOME/rpmdb" --checksig "$pkg" | grep -i 'signatures OK'
createrepo_c x86_64
gpg --batch -u "$key" -ab x86_64/repodata/repomd.xml
gpg --verify x86_64/repodata/repomd.xml.asc x86_64/repodata/repomd.xml
