class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261208.161"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261208.161/mew-v0.2.0-pre.20261208.161-aarch64-apple-darwin.tar.gz"
      sha256 "e00587843a49fc426a3e36189a0c8b6141b022c636b2fe56003d82c8e487e73a"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261208.161/mew-v0.2.0-pre.20261208.161-x86_64-apple-darwin.tar.gz"
      sha256 "11fbbe2f6fd6896556841526a00c82b752837424faaed5994e91093809c2f2fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261208.161/mew-v0.2.0-pre.20261208.161-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "070ee2532a6c9203dac42fb3add859c564df60c9b08c95f18826e3830621ff09"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261208.161/mew-v0.2.0-pre.20261208.161-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "449ebccb70846ca0e08190041a5835990212f329914c1a286b8f1ee9b8b54705"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
