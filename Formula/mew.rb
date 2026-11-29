class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261129.153"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261129.153/mew-v0.2.0-pre.20261129.153-aarch64-apple-darwin.tar.gz"
      sha256 "779bec3dc4d80cf9c4ade35178daa9904daeeb17b468abea642abf32f9d4b88b"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261129.153/mew-v0.2.0-pre.20261129.153-x86_64-apple-darwin.tar.gz"
      sha256 "74f52cd2ab4d8f44c734caf3cafcd567b13bec5cb8cfc03ab4636c16f30c9164"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261129.153/mew-v0.2.0-pre.20261129.153-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7ca241c91fd7767a553da05c3296315966a7608f6cec16b3f8e3776dc58fb9bd"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261129.153/mew-v0.2.0-pre.20261129.153-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "04215c39fb2ee80b018d2a66c2db5b8402029f3d538f9335794a827b31d631d9"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
