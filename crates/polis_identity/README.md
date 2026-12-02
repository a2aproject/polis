# polis_identity

Ed25519 agent identities expressed as `did:key`.

Carries the key material and encodings a JWT identity layer needs:

- PKCS#8 PEM private key, for the signer.
- JWK and JWKS public keys, for the verifier — a JWKS doubles as the DID
  allow-list.

Only `did:key` with Ed25519 is supported, per the DID design note. The DID
encoding itself lives in [`polis_did`](../polis_did); this crate is the agent
identity built on top of it.
