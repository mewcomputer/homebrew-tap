class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261218.171"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261218.171/mew-v0.2.0-pre.20261218.171-aarch64-apple-darwin.tar.gz"
      sha256 "46eafbc5416691b821f3e3b09ecd1efaa5f3edd964f99136e5276d514aa01c07"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261218.171/mew-v0.2.0-pre.20261218.171-x86_64-apple-darwin.tar.gz"
      sha256 "d335e6179288fda082696cf3f8834e4310e5373ec10d111b3812bd09bede97e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261218.171/mew-v0.2.0-pre.20261218.171-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3877eb09047011506e94dc3a9e5381820336bb0bccffec18e2d856406557319c"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261218.171/mew-v0.2.0-pre.20261218.171-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c6b26f5ee325635b8b444b0879d59db71f4093a1ae3a834d6b34d3d700c8e741"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
