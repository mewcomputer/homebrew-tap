class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261210.163"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261210.163/mew-v0.2.0-pre.20261210.163-aarch64-apple-darwin.tar.gz"
      sha256 "c717a0b6cc1277371c8bd0b34e2a809e85e72f46b8df0d0459619f6c546aa05b"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261210.163/mew-v0.2.0-pre.20261210.163-x86_64-apple-darwin.tar.gz"
      sha256 "eb1de20956b16a2a677e3284458740efc00ff389e564ffd20b19740ec6b3297e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261210.163/mew-v0.2.0-pre.20261210.163-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ffdd1667ef9cc62fd6a83d59b70aa435e29898668e5a67e8b4d55eca5fbb84b0"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261210.163/mew-v0.2.0-pre.20261210.163-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e0221b15c9e2846c508b688811701cae8a2d427188ef7e8a8947f77c85d2ccfb"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
