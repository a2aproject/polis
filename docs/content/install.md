# Install the CLI

You can install `polisctl` with Homebrew (macOS and Linux) or build it from
source. Each release also carries prebuilt archives, with a SHA-256 checksum,
on the [releases page](https://github.com/a2aproject/polis/releases).

## Homebrew

```bash
brew tap a2aproject/polis https://github.com/a2aproject/polis
brew install a2aproject/polis/polisctl
```

!!! warning "Trust the tap first"
    `a2aproject/polis` is a third-party tap, not part of the official Homebrew
    repositories. A formula is Ruby code that Homebrew runs on your machine.
    Tap it only if you trust this repository. To check what you will install,
    read
    [`Formula/polisctl.rb`](https://github.com/a2aproject/polis/blob/main/Formula/polisctl.rb)
    before you run `brew install`. The formula downloads the release archive
    and checks its SHA-256 checksum.

The formula covers macOS on Apple silicon (`arm64`) and Linux (`x86_64` and
`aarch64`). There is no Intel macOS build, use [Build](#build) instead.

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
git clone https://github.com/a2aproject/polis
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
