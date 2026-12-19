class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261219.173"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261219.173/mew-v0.2.0-pre.20261219.173-aarch64-apple-darwin.tar.gz"
      sha256 "389394fa4ee614135ff9dd71d74472b85ff0a4bc02f020a607094de8a9cb39d7"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261219.173/mew-v0.2.0-pre.20261219.173-x86_64-apple-darwin.tar.gz"
      sha256 "feb8b3ba23cab66f9a8d6a8d9d272efe439d1a88576c83412c3513aef287cf4b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261219.173/mew-v0.2.0-pre.20261219.173-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0e17232201945706172364b64eac66b262994f60a69a804d28d590449d252c33"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261219.173/mew-v0.2.0-pre.20261219.173-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d28b8c15d4cd80bde3deb3cff5aa9d9dcbde3a65ff8ed3fba678f68d4369acd1"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
