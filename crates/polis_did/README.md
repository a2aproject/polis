# polis_did

`did:key` identities and the JWKS derived from them.

The bottom of the identity stack: an Ed25519 keypair, its `did:key` encoding,
and the JWKS that names a set of such DIDs as a trusted-key set.

Everything above it — trust policy, credentials, SLIM admission — builds on
this crate, so it depends on nothing of theirs and knows nothing about SLIM.

Only `did:key` with Ed25519 is supported.
