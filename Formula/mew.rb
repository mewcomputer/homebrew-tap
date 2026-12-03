class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261203.156"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261203.156/mew-v0.2.0-pre.20261203.156-aarch64-apple-darwin.tar.gz"
      sha256 "19d68eb5130df907aac610d4e89c0422ff7c63db60316904ae0638cd8ef169ee"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261203.156/mew-v0.2.0-pre.20261203.156-x86_64-apple-darwin.tar.gz"
      sha256 "92a8ee17b7b42fb684ad29b3171b0149ec859c785787a55bf343b1d54c15b8ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261203.156/mew-v0.2.0-pre.20261203.156-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0a099dc7127f57ee45653ff4b13c90459a0de3b717f28f4e4c2d2d4bd0630d01"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261203.156/mew-v0.2.0-pre.20261203.156-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "521d53f7cd2df0fad461fcb320aeeaef7b2f489b57e6f7abd1c2dc6f599d25de"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
