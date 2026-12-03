# Overview

POLIS answers two questions about an agent: **who is it**, and **what may it
prove**. Everything here serves one of those.

## Who is it

An agent identity is an Ed25519 key encoded as a `did:key`. It is not minted
at random — it is *derived* from a human identity source (an OpenPGP key, an
SSH key, or raw seed bytes) through HKDF, so the same human and the same agent
name always yield the same DID, and an agent's name stays traceable to the
person who runs it.

That derivation is reproducible by anyone holding the human's *public* key,
which is what makes a claimed identity checkable rather than merely asserted.

## What may it prove

An identity on its own says nothing about entitlement. A credential does: an
SD-JWT verifiable credential, issued by an identity provider, held in a local
vault, and presented selectively. Claim *names* can be listed freely; claim
*values* are disclosed only when asked for, because revealing them should be
a decision rather than a side effect of looking.

Around those two sit the trust policy — bindings, grants, trust anchors and
proof freshness — that decides which identities and credentials to admit.

## What POLIS does not do

- It does not confine processes. That is
  [shadi](https://github.com/agntcy/shadi)'s job.
- It does not move messages between hosts. That is
  [agentbridge](https://github.com/agntcy/agentbridge)'s job.

Both depend on polis. Polis depends on neither, which is what lets a consumer
swap either one out.

## Next steps

- [Architecture](architecture.md) — the crates and how they stack.
- [Install the CLI](install.md) — building `polisctl`.
- [Getting Started](getting_started.md) — derive an identity end to end.
