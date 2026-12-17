#!/usr/bin/env bash
set -euo pipefail
# Generate a dedicated signing key for this APT repository.
# Keep the private key secret. Never commit it to GitHub.
gpg --quick-generate-key "Keith Mettoh <keithkipkorir26@gmail.com>" ed25519 sign 2y
FPR="$(gpg --with-colons --list-secret-keys | awk -F: '$1=="fpr"{print $10; exit}')"
echo "Fingerprint: $FPR"
echo
echo "Copy the private key into GitHub repository Settings > Secrets and variables > Actions"
echo "as APT_GPG_PRIVATE_KEY using:"
gpg --armor --export-secret-keys "$FPR"
echo
echo "Publish the matching public key for clients with:"
gpg --armor --export "$FPR"
