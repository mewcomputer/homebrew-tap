class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261207.160"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261207.160/mew-v0.2.0-pre.20261207.160-aarch64-apple-darwin.tar.gz"
      sha256 "fdf24cd004dbd85076a72c58010bea166acf0934a8198bdbbe5d9422a87b8f65"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261207.160/mew-v0.2.0-pre.20261207.160-x86_64-apple-darwin.tar.gz"
      sha256 "b635ac47fb5a48d55c09aa1c9f0b86196c7fa62d7edc1b370acc156e529be56b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261207.160/mew-v0.2.0-pre.20261207.160-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d308512b5e47ad01870285518c7205514142d589aac8099cb8541b409c922b46"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261207.160/mew-v0.2.0-pre.20261207.160-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "67d065fe800bdd250ce353c460d5cca3eb9f0273880ae5e39d72591dd57258a0"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
