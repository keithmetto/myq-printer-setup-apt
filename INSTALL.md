# Install MyQ Printer Setup from Keith Mettoh's APT repository

The repository URL will be:

`https://keithmetto.github.io/myq-printer-setup-apt/`

## Publisher
- **Name:** Keith Mettoh
- **Contact:** keithkipkorir26@gmail.com

## Repository signing

This APT repository is designed to publish signed Release metadata. The repository signing private key must be stored in the GitHub Actions secret `APT_GPG_PRIVATE_KEY` (and, if protected, `APT_GPG_PASSPHRASE`). Never commit the private key.

Generate a dedicated signing key locally with GnuPG, then add the exported ASCII-armored private key as the repository Actions secret. Publish the matching public key at the repository's `KEY.gpg` URL. Clients should verify its fingerprint through a trusted independent channel before installing it.

## Package upload

Upload the reviewed `.deb` installer to `packages/` in this repository. A push to `main` will build the Packages index, sign the Release metadata, and deploy the APT repository to GitHub Pages.

## Client setup

After the first successful deployment, users can install the public key and repository using the published `KEY.gpg` file and the stable distribution. Verify the key fingerprint before trusting it.

Example commands (replace the fingerprint placeholder with the verified fingerprint):

```bash
curl -fsSLo /tmp/keith-metto-archive-keyring.gpg https://keithmetto.github.io/myq-printer-setup-apt/KEY.gpg
gpg --show-keys --with-fingerprint /tmp/keith-metto-archive-keyring.gpg
sudo install -m 0644 /tmp/keith-metto-archive-keyring.gpg /usr/share/keyrings/keith-metto-archive-keyring.gpg
echo "deb [arch=amd64 signed-by=/usr/share/keyrings/keith-metto-archive-keyring.gpg] https://keithmetto.github.io/myq-printer-setup-apt stable main" | sudo tee /etc/apt/sources.list.d/keith-metto-myq.list
sudo apt update
sudo apt install myq-printer-setup
```

**Status:** Not ready for client installation until a package is uploaded, the signing secret is configured, and the GitHub Actions deployment succeeds.
