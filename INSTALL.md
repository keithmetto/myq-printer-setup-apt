# Install MyQ Printer Setup from Keith Mettoh's APT repository

Repository URL (after GitHub Pages is enabled and the first signed deployment succeeds):

`https://keithmetto.github.io/myq-printer-setup-apt/`

## Publisher
- **Name:** Keith Mettoh
- **Contact:** keithkipkorir26@gmail.com

## Current status

This repository is not yet ready for client installation. The package must first be committed under `packages/`, the repository signing secret configured, and the GitHub Pages workflow must complete successfully.

## Repository signing

Generate a dedicated signing key locally with GnuPG using `scripts/generate-signing-key.sh`. Add the exported ASCII-armored private key as the GitHub Actions repository secret `APT_GPG_PRIVATE_KEY`. If you protect the key with a passphrase, also add `APT_GPG_PASSPHRASE`.

Never commit the private key. Independently verify the public-key fingerprint before trusting it on client machines.

## Package publication

Place the reviewed Debian installer in `packages/myq-printer-setup_1.0_amd64.deb`. A push to `main` will generate the Packages index, sign the Release metadata, and deploy the APT repository to GitHub Pages.

## Client setup (only after successful deployment)

```bash
curl -fsSLo /tmp/keith-metto-archive-keyring.gpg https://keithmetto.github.io/myq-printer-setup-apt/KEY.gpg
gpg --show-keys --with-fingerprint /tmp/keith-metto-archive-keyring.gpg
sudo install -m 0644 /tmp/keith-metto-archive-keyring.gpg /usr/share/keyrings/keith-metto-archive-keyring.gpg
echo "deb [arch=amd64 signed-by=/usr/share/keyrings/keith-metto-archive-keyring.gpg] https://keithmetto.github.io/myq-printer-setup-apt stable main" | sudo tee /etc/apt/sources.list.d/keith-metto-myq.list
sudo apt update
sudo apt install myq-printer-setup
```

Do not run these commands until the Pages deployment is live and the key fingerprint has been verified.
