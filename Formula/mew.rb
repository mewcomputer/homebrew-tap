class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261204.157"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261204.157/mew-v0.2.0-pre.20261204.157-aarch64-apple-darwin.tar.gz"
      sha256 "3cb338b1599ae6088ea20731a748bee265281abcc90499da84ad15bb9e4d33f2"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261204.157/mew-v0.2.0-pre.20261204.157-x86_64-apple-darwin.tar.gz"
      sha256 "f49ea7be9a18472b6187d26c98af655af0703df5017f6e7152e1cb2a1732222c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261204.157/mew-v0.2.0-pre.20261204.157-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "afd74ec4f43d8d4025561f275c85503a86a5f9cb5f2ec10675860491972a1a54"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261204.157/mew-v0.2.0-pre.20261204.157-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "95500bac0b89ede584c3157982cc0b55021d3b42bdc4e9697cfed98fe1a751f0"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
