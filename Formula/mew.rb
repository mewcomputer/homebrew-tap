class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261226.183"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261226.183/mew-v0.2.0-pre.20261226.183-aarch64-apple-darwin.tar.gz"
      sha256 "799c2cb05d170a0bfed06ab66a6b8ad72bb9493e0b12cf3ab6daa6fbcc783088"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261226.183/mew-v0.2.0-pre.20261226.183-x86_64-apple-darwin.tar.gz"
      sha256 "c6985f4799fc18842f7e5dce5725583d6ed702a5e9254fb63648ae7f722162ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261226.183/mew-v0.2.0-pre.20261226.183-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e4ca7c51658b66b62e0491b0dc00b6ef650a840eaafb58ac7cdc9bb567d6267d"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261226.183/mew-v0.2.0-pre.20261226.183-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3560e7897e8eda9eb2b0ac5553fdbf813644c9ea688eaaebacb03453045fafb1"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
