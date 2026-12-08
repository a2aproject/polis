# Copyright AGNTCY Contributors (https://github.com/agntcy)
# SPDX-License-Identifier: Apache-2.0

class Polisctl < Formula
  desc "polisctl: identity, trust and credential operations for POLIS."
  homepage "https://github.com/agntcy/polis"
  version "0.2.0"
  license "Apache-2.0"
  head "https://github.com/agntcy/polis.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/agntcy/polis/releases/download/agntcy-polis-cli-v0.2.0/polisctl-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "6e6593c1f34e70a0f19925db08f6e6331c53f788675196f813216b4ef1ab8bb3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agntcy/polis/releases/download/agntcy-polis-cli-v0.2.0/polisctl-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1bb33f3f51511f432ac5c3936c1e939e1ac3076b185f7dabf1fdd5a503decab5"
    end

    on_intel do
      url "https://github.com/agntcy/polis/releases/download/agntcy-polis-cli-v0.2.0/polisctl-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c137411d0ad75c28dacd3afdcd4b7198261d1ac1df06d8d65941ba73d0a3048"
    end
  end

  def install
    bin.install "polisctl"
  end

  test do
    assert_match "polisctl", shell_output("#{bin}/polisctl --help")
  end
end
