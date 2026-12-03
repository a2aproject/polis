# Install the CLI

`polisctl` is built from source. POLIS has cut no releases yet: there are no
prebuilt archives, no Homebrew formula and no WinGet manifest, and the
`agntcy-polis-*` crates are not on crates.io. That first publish is tracked in
[agntcy/polis#7](https://github.com/agntcy/polis/issues/7).

## Requirements

The toolchain is pinned in `rust-toolchain.toml` (currently 1.100.0); the
workspace MSRV is 1.98. `rustup` picks the pinned toolchain up automatically
inside a checkout.

Some commands need platform support:

- **OpenPGP input** (`did-from-gpg`, `derive-agent-did` with a GPG source)
  reads an exported key file. It does not shell out to `gpg`.
- **Secret storage** uses the OS keychain. On Linux that is a Secret Service
  provider; on macOS, the login keychain.

## Build

```bash
git clone https://github.com/agntcy/polis
cd polis
cargo build --release -p agntcy-polis-cli
```

The binary lands at `target/release/polisctl`. Put it on `PATH`, or run it
through cargo:

```bash
cargo run -p agntcy-polis-cli -- --help
```

## Check it

```bash
polisctl --help
```

It should list `credential`, `did-from-gpg`, `did-from-github`,
`did-from-ssh`, `derive-agent-did`, `derive-agent-identity` and
`verify-agent-identity`.

## Next steps

- [Getting Started](getting_started.md) — derive an agent identity.
- [CLI Reference](cli.md) — every command and flag.
