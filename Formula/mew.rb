class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261130.154"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261130.154/mew-v0.2.0-pre.20261130.154-aarch64-apple-darwin.tar.gz"
      sha256 "5295db67885785ae2d6358e00781ebc1932a010660f247d49b0269b92310a31a"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261130.154/mew-v0.2.0-pre.20261130.154-x86_64-apple-darwin.tar.gz"
      sha256 "2d2c343d6656fd96696e163e20e2d420d13014c48becd975c67108889c262f4b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261130.154/mew-v0.2.0-pre.20261130.154-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3366577a4abe5c0533a172d6f961f66818bf7184b9f75cdbb5dbd946608a022d"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261130.154/mew-v0.2.0-pre.20261130.154-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fae2d288dce6ef97f89ef31fd5af9c5b8cfb7f1283301d5b17828694895d2ace"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
