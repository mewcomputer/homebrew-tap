class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261211.164"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261211.164/mew-v0.2.0-pre.20261211.164-aarch64-apple-darwin.tar.gz"
      sha256 "1b751da2354cd8add13299659c85d2b5532aab1884eb2e1b5b44fa023c97ebf9"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261211.164/mew-v0.2.0-pre.20261211.164-x86_64-apple-darwin.tar.gz"
      sha256 "6051825d028d35ea9847dc7f3591b96d854ef81a6b9f13b019cc48b33a8250f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261211.164/mew-v0.2.0-pre.20261211.164-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "751c2bb732e92ebea50a9c3a4aca217cd868abd686480bca19fc2182c4a0404a"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261211.164/mew-v0.2.0-pre.20261211.164-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aab35fc063f351fbf28a53dd43271a9a7c72e41fba8b3171c4bb43c722a57fb9"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
