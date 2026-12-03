# polis_credential

A local verifiable-credential vault, and the SD-JWT VC format that currently
fills it.

The two are deliberately separate. `vault` and `store` know nothing about
SD-JWT — they keep opaque credential bytes under columns they can query —
while `sd_jwt` owns everything tilde-separated. A second credential format
lands as a sibling of `sd_jwt`, not as a change to the storage.

Also holds the DCQL query types and the JWKS handling used when presenting a
credential.

## Storage

The vault is backed by the keyring from [`polis_secrets`](../polis_secrets).
Set `SHADI_CREDENTIAL_BACKEND=sqlcipher` to keep it in SQLCipher instead. The
`SHADI_` prefix predates the split and is kept for now.
