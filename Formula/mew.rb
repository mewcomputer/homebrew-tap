class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20270101.189"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20270101.189/mew-v0.2.0-pre.20270101.189-aarch64-apple-darwin.tar.gz"
      sha256 "0262d4a497bd3ee50078731a62cb911c8d81063b55af3650bda2717c04a62f30"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20270101.189/mew-v0.2.0-pre.20270101.189-x86_64-apple-darwin.tar.gz"
      sha256 "6cf42e8ef9404b16db7ae43d6acffabb2ee40e4b2982599b86db5a283bf0b9b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20270101.189/mew-v0.2.0-pre.20270101.189-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4bd0cd970d1ca2fea1526abb1ae712dad2af302eeada8df2c81010ebb16a7d14"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20270101.189/mew-v0.2.0-pre.20270101.189-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d0d0932d1d2dc494a2163b5106d7196724bec3f7812845eb7cadcab0294693ef"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
