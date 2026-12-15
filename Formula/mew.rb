class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261214.167"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261214.167/mew-v0.2.0-pre.20261214.167-aarch64-apple-darwin.tar.gz"
      sha256 "4138f19fae14d390bb7f1a2d8419932332336bfd579a22ee42b42d3044c6c9f7"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261214.167/mew-v0.2.0-pre.20261214.167-x86_64-apple-darwin.tar.gz"
      sha256 "e26189de174e4e2406973eac83e4b44b54555920ef2153de4bde6385c8965e2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261214.167/mew-v0.2.0-pre.20261214.167-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fc7c39b049102206d98a277a5005a48dccc58cf9843465006c80f668117d83ee"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261214.167/mew-v0.2.0-pre.20261214.167-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "53a1bb625f09dc6aadb8643989bee54aa42b9a7eb31bf9b33225045e1fc90974"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
