class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261220.177"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261220.177/mew-v0.2.0-pre.20261220.177-aarch64-apple-darwin.tar.gz"
      sha256 "afade4a5b94fcb77728ee043c6c25a5ca83f73be39597d2ca67f7d09618af9dd"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261220.177/mew-v0.2.0-pre.20261220.177-x86_64-apple-darwin.tar.gz"
      sha256 "8baa00daa49943d694636e53ef946c394c615ca2e9da99d187d5657d8d84396d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261220.177/mew-v0.2.0-pre.20261220.177-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5b4a5d99178bc26837e6963b557098355c9d622f2121cd26bc6319a84d641fb1"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261220.177/mew-v0.2.0-pre.20261220.177-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ea37154e7cd133eb5ab72ca8bd6c8346ccc88e5e3953addd23fde6e1385a41b4"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
