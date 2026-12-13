class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261212.165"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261212.165/mew-v0.2.0-pre.20261212.165-aarch64-apple-darwin.tar.gz"
      sha256 "da15acea332e7241137a371fc22c569b70f4ef4b900bda92f78f5a04748c3854"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261212.165/mew-v0.2.0-pre.20261212.165-x86_64-apple-darwin.tar.gz"
      sha256 "40e845739692df6d39eac1825c92478206e970ddf5a7b8a1eb82a00ce329d840"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261212.165/mew-v0.2.0-pre.20261212.165-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9ba5587547a6d20869d1720ab84249544968c7a497779099a13a881317d33480"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261212.165/mew-v0.2.0-pre.20261212.165-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ead9ddb29246a0e1ba376265eb16d4be8f7f7093df83a458513f0cab9e4a4b94"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
