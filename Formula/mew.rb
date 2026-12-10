class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261209.162"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261209.162/mew-v0.2.0-pre.20261209.162-aarch64-apple-darwin.tar.gz"
      sha256 "2c16c8402fccf3454dc143284165ee682b5aabe92eb4e96a8e485ab35ac03559"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261209.162/mew-v0.2.0-pre.20261209.162-x86_64-apple-darwin.tar.gz"
      sha256 "3e9da9affa7b15a1a6af4d715de5764dc922997598ee8e91e5a616dbf2fec96e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261209.162/mew-v0.2.0-pre.20261209.162-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0c8ec9e27c95901873d1536d54c6dc05ef2daed18dabdcbe4187ca1208bdaae7"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261209.162/mew-v0.2.0-pre.20261209.162-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8d2e3495aca1aabeb578250e29f91dbd949efa34844f7f55df2652b6acb911cd"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
