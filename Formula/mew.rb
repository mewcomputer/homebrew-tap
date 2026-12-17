class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261217.170"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261217.170/mew-v0.2.0-pre.20261217.170-aarch64-apple-darwin.tar.gz"
      sha256 "cd39c56738aceb7cbbffd68eff2d3d79a8e4d86095ab0df8fb2f43563605b099"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261217.170/mew-v0.2.0-pre.20261217.170-x86_64-apple-darwin.tar.gz"
      sha256 "8909d2a3f02c5baac89fd20c00b673e43498e4fd9718c8225fb78ac57e26c783"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261217.170/mew-v0.2.0-pre.20261217.170-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "288c674b9b4469959365c12884d53c5cb8726010ed06450f9e9bf9e18414b8ee"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261217.170/mew-v0.2.0-pre.20261217.170-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f43e17cd29d62e0d4ae081232ce745217e51839256581cd0f17b7db581a328d7"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
