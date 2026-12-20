class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261220.174"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261220.174/mew-v0.2.0-pre.20261220.174-aarch64-apple-darwin.tar.gz"
      sha256 "6be141019dc300015bd92fe00d5c45c281b541d26421335bb2c5b5fed1798bba"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261220.174/mew-v0.2.0-pre.20261220.174-x86_64-apple-darwin.tar.gz"
      sha256 "a2978304ebce528a7886a4a9f046772cd528da749b8531929f6450c62e5eb8eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261220.174/mew-v0.2.0-pre.20261220.174-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7fff03a29737ff430e2ccf4c9fab6fdb55f5f53884fd1822e1a48e1cb6662b80"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261220.174/mew-v0.2.0-pre.20261220.174-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a1d39aa32607a6cc4e6485eb222e1231b484c2b5c2202a1675ef96dfa48622cf"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
