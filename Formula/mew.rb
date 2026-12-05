class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261205.158"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261205.158/mew-v0.2.0-pre.20261205.158-aarch64-apple-darwin.tar.gz"
      sha256 "d9c25b9f9795d1e1d512b122833357870bd2a74dd81bf360c7d0484fb90584fa"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261205.158/mew-v0.2.0-pre.20261205.158-x86_64-apple-darwin.tar.gz"
      sha256 "e08367e49e0b259bfc24f45c82251f5256576e4edcc4d97ebf4d3b72e8532d28"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261205.158/mew-v0.2.0-pre.20261205.158-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a71e00a5f5845fdcf69061570e815646c30772865a3bb1cec4b6600280dbdeaa"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261205.158/mew-v0.2.0-pre.20261205.158-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d16a3d3bbc36fdc76206ded925f6d06d07e3d9d0636504d5cedf2101de56d26a"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
