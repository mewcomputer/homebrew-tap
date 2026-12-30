class Mew < Formula
  desc "Terminal AI coding assistant"
  homepage "https://mew.computer"
  version "0.2.0-pre.20261230.187"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261230.187/mew-v0.2.0-pre.20261230.187-aarch64-apple-darwin.tar.gz"
      sha256 "8dd004da60c01f9c4d2bae89c7a8ad1328611a5ac8b99740da5b593c47b63aa7"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261230.187/mew-v0.2.0-pre.20261230.187-x86_64-apple-darwin.tar.gz"
      sha256 "8ff33e4163c80148f564a8416c8dc21cdc43c7b6456230d80e631c07768b2272"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261230.187/mew-v0.2.0-pre.20261230.187-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dad232cfe8b38861d5e851d50c35722d9f7d5913bab1c18f83c021cc77a3f282"
    end
    on_intel do
      url "https://github.com/mewcomputer/mew/releases/download/nightly-v0.2.0-pre.20261230.187/mew-v0.2.0-pre.20261230.187-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c5cc221ee49dd8db07c1e81c71d10c59731786f2dabe9057e134ed0a4b506a4"
    end
  end

  def install
    bin.install "bin/mew"
  end

  test do
    system "#{bin}/mew", "--version"
  end
end
