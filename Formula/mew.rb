class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261213.166"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261213.166/mew-v0.2.0-pre.20261213.166-aarch64-apple-darwin.tar.gz"
      sha256 "ace4bef56ed85b02f01c7d854f88d25b15f088241e4328c512ab779135fc56ba"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261213.166/mew-v0.2.0-pre.20261213.166-x86_64-apple-darwin.tar.gz"
      sha256 "8a432b15ac77f553ab07b2b53a784c15eea4b1fc2fbfafeae5fe45f107dfe425"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261213.166/mew-v0.2.0-pre.20261213.166-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fa8423802f0030313954c361c943dbdcb20e4938971289338144b3d7c5a0e472"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261213.166/mew-v0.2.0-pre.20261213.166-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b995e670c63f496a7cf3cdfda4050ec4886bcc371ab2326f251a5ed2d75fdad5"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
