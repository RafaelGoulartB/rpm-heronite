#!/usr/bin/env bash
set -euo pipefail
[[ $(uname -m) == x86_64 ]] || { echo "Heronite requires x86_64" >&2; exit 1; }
root=()
if (( EUID != 0 )); then root=(sudo); fi
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
curl -fsSL --retry 3 https://rafaelgoulartb.github.io/rpm-heronite/heronite.asc -o "$tmp/key.asc"
fingerprints=$(gpg --homedir "$tmp" --batch --show-keys --with-colons "$tmp/key.asc" | awk -F: '$1=="fpr" {print $10}')
[[ $fingerprints == B2F4F81D6016FD11D19635D20951ED0E4736955D ]] || { echo "Unexpected signing key" >&2; exit 1; }
"${root[@]}" install -Dm644 "$tmp/key.asc" /etc/pki/rpm-gpg/RPM-GPG-KEY-heronite
cat > "$tmp/heronite.repo" <<'REPO'
[heronite]
name=Heronite
baseurl=https://rafaelgoulartb.github.io/rpm-heronite/$basearch/
enabled=1
gpgcheck=1
repo_gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-heronite
metadata_expire=1h
REPO
"${root[@]}" install -m644 "$tmp/heronite.repo" /etc/yum.repos.d/heronite.repo
"${root[@]}" dnf -y install heronite
