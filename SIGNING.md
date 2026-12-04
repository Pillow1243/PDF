# SIGNING.md — keystore and release signing

## Keystore (generated in this repo)

- File: `android/keys/bf-release.jks` (PKCS12-format keystore, `.jks` extension)
- Alias: `bargon-release`
- Algorithm: RSA 2048, self-signed X.509 certificate, valid 10,000 days
- Store password: set in CI via `secrets.KEYSTORE_PASSWORD` (≥24 random chars, generated)
- Key password: set in CI via `secrets.KEY_PASSWORD` (same value as store password)
- Key alias: `bargon-release` (set in CI via `secrets.KEY_ALIAS`)
- Keystore base64 payload: set in CI via `secrets.KEYSTORE_BASE64`

## Certificate fingerprint (SHA-256)

`20:F9:B9:6A:12:59:FE:6B:FF:4D:34:D9:D4:72:7F:C2:5A:C6:99:0A:81:29:87:4F:8D:0C:F3:69:F7:D0:08:93`

This is the identity that signs every release. Existing users can only receive
updates signed with this same key. **Losing it means never being able to update
the app for existing users.**

## Upload key vs. Google Play App Signing

This keystore is the **upload key**. When publishing to Google Play, Google Play
App Signing holds the real signing key, so the app's identity survives an
upload-key rotation. Rotate the upload key only if it is compromised.

## CI usage

`.github/workflows/android-release.yml` decodes `secrets.KEYSTORE_BASE64` into
`android/keys/bf-release.jks` and writes `android/key.properties` from
`secrets.KEYSTORE_PASSWORD`, `secrets.KEY_ALIAS`, `secrets.KEY_PASSWORD`. Never
commit the keystore or key.properties to the repository.

## Encrypted backup (custody instruction)

1. Archive the keystore: `tar czf bf-release-keystore.tar.gz android/keys/bf-release.jks`
2. Encrypt it: `openssl enc -aes-256-cbc -salt -pbkdf2 -in bf-release-keystore.tar.gz -out bf-release-keystore.tar.gz.aes -pass pass:<backup-password>`
3. Store the `.aes` archive in Drive/Dropbox.
4. Store `<backup-password>` in a password manager, separate from the archive.
5. Verify the backup: decrypt and list the keystore before deleting local copies.

**Restore:** `openssl enc -d -aes-256-cbc -pbkdf2 -in bf-release-keystore.tar.gz.aes -out bf-release-keystore.tar.gz -pass pass:<backup-password> && tar xzf bf-release-keystore.tar.gz`

## Never

- Never put a secret in chat — not the password, not the base64, not the fingerprint of a private key.
- Never commit `android/keys/`, `android/key.properties`, or `local.properties` with real values.
- Never ship the keystore inside the APK or bundle.
- Never reuse this key for another product.
- Never log `KEYSTORE_PASSWORD` or `KEY_PASSWORD` in CI output.