class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261221.178"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261221.178/mew-v0.2.0-pre.20261221.178-aarch64-apple-darwin.tar.gz"
      sha256 "9553e4333671f3ec375d84216731ad5e3acccdae49c85e717b7ff82b952e2e45"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261221.178/mew-v0.2.0-pre.20261221.178-x86_64-apple-darwin.tar.gz"
      sha256 "b61cdef4bbbf8eab33d5501a1b168df01b8b258c348a826574719023c36fc2b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261221.178/mew-v0.2.0-pre.20261221.178-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "76b5b2c48993c8f56e87a3d244bc0714460c291fa10620147ca8a24c9efa29fb"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261221.178/mew-v0.2.0-pre.20261221.178-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9aa948bafdd47a40b78e9797bd78d17676a22f3962debf6a5e731b27a21c64c9"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
