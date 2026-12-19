class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261219.172"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261219.172/mew-v0.2.0-pre.20261219.172-aarch64-apple-darwin.tar.gz"
      sha256 "bbd82cfa91d1200b6c9e6b2412c87219a8cd4ec641512ad96d493bc5934481cd"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261219.172/mew-v0.2.0-pre.20261219.172-x86_64-apple-darwin.tar.gz"
      sha256 "bc05bc35e6e413f32f436a1e955e2d4900472dedfd9584c7b06e56cf685f283e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261219.172/mew-v0.2.0-pre.20261219.172-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7d0c57c0c313dd6c518ca21269cd587588fec56144122e10bfb83cf04fb8d4e5"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261219.172/mew-v0.2.0-pre.20261219.172-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d427d4eb24063ec5636050030e755121c440529c9c3e2909040a0caf1b7964d9"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
