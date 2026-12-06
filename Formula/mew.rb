class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261206.159"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261206.159/mew-v0.2.0-pre.20261206.159-aarch64-apple-darwin.tar.gz"
      sha256 "fe526c4b6421d4443360519b20228294b62431e5aaec8e34b5daf33c9c3b030f"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261206.159/mew-v0.2.0-pre.20261206.159-x86_64-apple-darwin.tar.gz"
      sha256 "561cc8da1970740431098be67fe5d7e7bb2ca341cdecc9ff169740362ac73238"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261206.159/mew-v0.2.0-pre.20261206.159-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "99dde22720a07f04c8b458fea40a09c2fba44e61132ea7cb6ef531c7b6c3d0df"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261206.159/mew-v0.2.0-pre.20261206.159-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d615f6f05da1ea10214ef62a4cc4e57e899bfd84fd10fc97d7ced8b219b80b3d"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
