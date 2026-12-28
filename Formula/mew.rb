class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261228.185"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261228.185/mew-v0.2.0-pre.20261228.185-aarch64-apple-darwin.tar.gz"
      sha256 "0cbc2eab3318aeadf0d0ecf9f861f193edd430315fc738b828cfb1aebe04c37b"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261228.185/mew-v0.2.0-pre.20261228.185-x86_64-apple-darwin.tar.gz"
      sha256 "09cfd965580aa354fb23054faf28da07b9f234fe2502f851eb8e8ecc6dc45eba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261228.185/mew-v0.2.0-pre.20261228.185-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8c13459ec5d0474495edd2e3674ebeeabea4ac327a1763cbc3d7e31a4be290e8"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261228.185/mew-v0.2.0-pre.20261228.185-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1bf752cb68a2f80ac9840b49313c2bf897b64dd8fee4b48dbe6032950b68f0dd"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
