class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261231.188"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261231.188/mew-v0.2.0-pre.20261231.188-aarch64-apple-darwin.tar.gz"
      sha256 "2c026cc702d2ade5f134df9afa7fd0303ab1058f4d2399039c370764868f42b6"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261231.188/mew-v0.2.0-pre.20261231.188-x86_64-apple-darwin.tar.gz"
      sha256 "dea679f0c9ff01e395c50e8cbe548297ad4ac0491742edd58f6e7635e922446b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261231.188/mew-v0.2.0-pre.20261231.188-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9ec86d8afbf7eb67f6f5ec8d3e54567ab50da8a95f1dc30f1ede2b55ff329860"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261231.188/mew-v0.2.0-pre.20261231.188-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5864a1cf26cf3d189125123f9b28c8f9c2fb1d131314079cc6e928f562d6bc0e"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
