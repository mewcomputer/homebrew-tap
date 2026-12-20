class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261220.175"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261220.175/mew-v0.2.0-pre.20261220.175-aarch64-apple-darwin.tar.gz"
      sha256 "b39fb45ecd4547bba14f79c5a3115f4d68a7abea4feca5d384d6507d7da7ca6e"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261220.175/mew-v0.2.0-pre.20261220.175-x86_64-apple-darwin.tar.gz"
      sha256 "bd405ea470d62f62a5068de1c660526b77e0503700a009a87756e403d26f2398"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261220.175/mew-v0.2.0-pre.20261220.175-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9a58736f23f8d6dfb0d1571bb0e179b628d5ea5ffb4ca34f38567aca4585cdb0"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261220.175/mew-v0.2.0-pre.20261220.175-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "64e6e64bafc1b2098575ccf0ecd831df45dcfddb6bd39666f3f5d59ff8f3e37e"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
