class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261222.179"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261222.179/mew-v0.2.0-pre.20261222.179-aarch64-apple-darwin.tar.gz"
      sha256 "4c662208cb682c43204f2e00043306a71b04df698a54f689f7bba3f7cf5a77f7"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261222.179/mew-v0.2.0-pre.20261222.179-x86_64-apple-darwin.tar.gz"
      sha256 "333c265f8a1104e712bd85e6149c989b457b18ae1811893fc3aa0523b427e23d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261222.179/mew-v0.2.0-pre.20261222.179-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f7980ad37e4d281f738901620b3d313d6047948027c49f4722acf79f485299a9"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261222.179/mew-v0.2.0-pre.20261222.179-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "64d08ca00ae1621f4e9d2d11feddc76cdd247f0629da6e548864bc9a4259b85a"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
