# polisctl

Identity, trust and credential operations.

These commands moved out of `shadictl`, which keeps sandboxing only. Deriving
an agent's key, naming it as a `did:key`, and issuing, holding or checking a
credential are all identity work, so they live with the identity crates rather
than with the sandbox.

## Commands

| Command | Purpose |
| --- | --- |
| `credential` | Inspect the local OpenID4VC credential vault |
| `did-from-gpg` | Build a `did:key` document from a GPG Ed25519 public key |
| `did-from-github` | Build one from a GitHub account's published key |
| `did-from-ssh` | Build one from an SSH Ed25519 public key |
| `derive-agent-did` | Derive an agent DID from a human GPG key |
| `derive-agent-identity` | Derive local agent identities from a human identity source |
| `verify-agent-identity` | Check that an agent identity derives from a human one |

## Install

```bash
cargo install agntcy-polis-cli
```
