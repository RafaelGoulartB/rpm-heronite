# Heronite for Fedora

Install the signed RPM repository and Heronite on x86_64. You need curl, GnuPG and sudo.

```bash
curl -fsSL https://rafaelgoulartb.github.io/rpm-heronite/install.sh | bash
```

The [installer](install.sh) checks the repository key fingerprint before adding the repository. Review it before running. Use a DNF-based Fedora system. If you already use the Heronite COPR, keep using it instead of enabling both repositories.

Future releases arrive through `sudo dnf upgrade`.

Signing key fingerprint: `B2F4F81D6016FD11D19635D20951ED0E4736955D`

## Publishing

GitHub Actions checks the latest stable [Heronite release](https://github.com/RafaelGoulartB/Heronite/releases/latest) twice an hour. It verifies the Minisign signature, version and package SHA-256 before signing the RPM and repository metadata and deploying to GitHub Pages. Run the workflow manually to republish.
