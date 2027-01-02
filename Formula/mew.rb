class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20270102.190"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20270102.190/mew-v0.2.0-pre.20270102.190-aarch64-apple-darwin.tar.gz"
      sha256 "7652444f163cab64c91c24308f24093a77b0253380718446400a64a912ae99c5"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20270102.190/mew-v0.2.0-pre.20270102.190-x86_64-apple-darwin.tar.gz"
      sha256 "2360983e1886c3481685007798fb24bf04623cf842b10979e1ed481d0dce171e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20270102.190/mew-v0.2.0-pre.20270102.190-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cef00e7711aa4dd0a94440facdbc414ab67baa6f7cafa5cbe2f5ee0a8670f31d"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20270102.190/mew-v0.2.0-pre.20270102.190-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1d1aecbdac82810f641c6b54164fff361773dd8925d5aa455f06cfb16da2b877"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
