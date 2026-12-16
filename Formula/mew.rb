class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261216.168"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261216.168/mew-v0.2.0-pre.20261216.168-aarch64-apple-darwin.tar.gz"
      sha256 "1ea2cbc5e19b9453b261304c30438dc8e3c29270f2f21d4f3afc8f9bd093b6f6"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261216.168/mew-v0.2.0-pre.20261216.168-x86_64-apple-darwin.tar.gz"
      sha256 "725be143e90e25c339d509218c674300ce9763cd6a17613d52e6ad42d2415496"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261216.168/mew-v0.2.0-pre.20261216.168-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1e3c2a96a652b6528a5798cf2a35e18d6a713c0784c08befde00b6c313f7d701"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261216.168/mew-v0.2.0-pre.20261216.168-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "44ef19b43ec5acfa763cb8eccc8b6a0e0842f35eb029f7f72aa6da3f55e842ff"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
