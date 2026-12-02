class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261201.155"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261201.155/mew-v0.2.0-pre.20261201.155-aarch64-apple-darwin.tar.gz"
      sha256 "71bad4e3a1164c3a077a568a1727475a66a01fdb55159d845fc5aa5169293469"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261201.155/mew-v0.2.0-pre.20261201.155-x86_64-apple-darwin.tar.gz"
      sha256 "aa43ac5363151dc1447b59c2c0f0a6c140ea788e6d70252ab577f57d8763f76b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261201.155/mew-v0.2.0-pre.20261201.155-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "acc74ca09582273c47dffd3e5c799d91904155e9eb8d316b69fd9b7b0dfc6184"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261201.155/mew-v0.2.0-pre.20261201.155-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ffb3a7a08fc19381130b07c38b10814d9c7184077cd982cb39edfa34f0a36596"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
