# Copyright AGNTCY Contributors (https://github.com/agntcy)
# SPDX-License-Identifier: Apache-2.0

class Polisctl < Formula
  desc "polisctl: identity, trust and credential operations for POLIS."
  homepage "https://github.com/agntcy/polis"
  version "0.1.2"
  license "Apache-2.0"
  head "https://github.com/agntcy/polis.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/agntcy/polis/releases/download/agntcy-polis-cli-v0.1.2/polisctl-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "086799ae04cdaf6b30e0b6c45b9af8b5a1d19a52e61f01eb9ed947b6b9931c31"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agntcy/polis/releases/download/agntcy-polis-cli-v0.1.2/polisctl-v0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7e26f62d30a56b37b4c670d82e2a342f3ee5f3792110c0b5a21c173bc582d402"
    end

    on_intel do
      url "https://github.com/agntcy/polis/releases/download/agntcy-polis-cli-v0.1.2/polisctl-v0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e480e20d156ca1251c639c3f062b033497206bd89553a069aa6d85c23f4a4ce3"
    end
  end

  def install
    bin.install "polisctl"
  end

  test do
    assert_match "polisctl", shell_output("#{bin}/polisctl --help")
  end
end
