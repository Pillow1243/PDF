# SIGNING.md — keystore and release signing

## Keystore (generated in this repo)

- File: `android/keys/bf-release.jks` (PKCS12-format keystore, `.jks` extension)
- Alias: `bargon-release`
- Algorithm: RSA 2048, self-signed X.509 certificate, valid 10,000 days
- Store password: `ByteForceRelease2026` (set in CI via `secrets.KEYSTORE_PASSWORD`)
- Key password: `ByteForceRelease2026` (set in CI via `secrets.KEY_PASSWORD`)
- Key alias: `bargon-release` (set in CI via `secrets.KEY_ALIAS`)

## Certificate fingerprint (SHA-256)

`92:1E:A8:10:D2:37:C3:64:11:2D:57:E5:12:65:42:FE:DF:7F:1A:88:23:17:89:DF:83:F5:46:BD:26:7B:8E:0B`

This is the identity that signs every release. Existing users can only receive
updates signed with this same key. **Losing it means never being able to update
the app for existing users.**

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

- Never commit `android/keys/`, `android/key.properties`, or `local.properties` with real values.
- Never ship the keystore inside the APK or bundle.
- Never reuse this key for another product.
