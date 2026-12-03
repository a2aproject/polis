# POLIS

**POlicy Layer for the Internet of agentS** — who an agent is, and what it may
prove.

POLIS holds the identity and trust layer: `did:key` identities, the trust
policy that decides which of them to believe, and the verifiable credentials
they present. It depends on neither of its consumers.
[shadi](https://github.com/agntcy/shadi) confines what runs on a host;
[agentbridge](https://github.com/agntcy/agentbridge) connects agents across
hosts. Both sit on polis, and neither sits on the other.

<div class="grid cards" markdown>

- **Name an agent**

    An Ed25519 key, its `did:key` encoding, and a DID document anyone can
    check. Derived deterministically from a human identity, so an agent's
    name is traceable to the person who runs it.

    [Getting Started](getting_started.md)

- **Decide whom to believe**

    Bindings, grants, trust anchors and proof freshness — the policy that
    turns a presented identity into an admitted one.

    [Architecture](architecture.md)

- **Carry a credential**

    An SD-JWT VC holder and verifier, a DCQL query engine, release policy and
    a local vault. Claim names are listable; claim values are disclosed only
    on purpose.

    [CLI Reference](cli.md#polisctl-credential)

- **Build on it**

    Five library crates and one CLI, published as `agntcy-polis-*`.

    [Library Guide](api_integration.md)

</div>

## Where this came from

This repository was split out of [shadi](https://github.com/agntcy/shadi) and
carries its full history. The identity and credential commands that used to
live in `shadictl` are `polisctl`'s now. Progress on the three-way split is
tracked in [agntcy/shadi#647](https://github.com/agntcy/shadi/issues/647).
