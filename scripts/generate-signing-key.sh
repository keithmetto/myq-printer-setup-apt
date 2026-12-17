#!/usr/bin/env bash
set -euo pipefail
# Generate a dedicated signing key for Keith Mettoh's APT repository.
# Keep the private key secret. Never commit it to GitHub.
gpg --quick-generate-key "Keith Mettoh <keithkipkorir26@gmail.com>" ed25519 sign 2y
FPR="$(gpg --with-colons --list-secret-keys | awk -F: '$1=="fpr"{print $10; exit}')"
echo "Fingerprint: $FPR"
echo
echo "Add the following private key as GitHub Actions secret APT_GPG_PRIVATE_KEY:"
gpg --armor --export-secret-keys "$FPR"
echo
echo "Public key (publish as KEY.gpg and independently verify its fingerprint):"
gpg --armor --export "$FPR"
