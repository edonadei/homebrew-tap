class Caliper < Formula
  desc "A lightweight evaluation harness for agent skills"
  homepage "https://github.com/edonadei/caliper"
  version "0.27.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/edonadei/caliper/releases/download/v0.27.2/caliper-aarch64-apple-darwin.tar.gz"
      sha256 "00107f672ce9d4290b143f1d8954497d4eadbb9b638560bfb1d5a83ac119de9b"
    end

    on_intel do
      url "https://github.com/edonadei/caliper/releases/download/v0.27.2/caliper-x86_64-apple-darwin.tar.gz"
      sha256 "274e319c6c78e747c1a6c092587834c5b1986fa552c3b4ac7c6c585583338e14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edonadei/caliper/releases/download/v0.27.2/caliper-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c4db1d1908aec6568b12276dd2ddb9f2fbed0b4ad1b7b8fc7ee9dd4e13767ff3"
    end

    on_intel do
      url "https://github.com/edonadei/caliper/releases/download/v0.27.2/caliper-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0013b5193c867742eeebc342cf0015eb6e64e006e1480e901496ca3340e1856b"
    end
  end

  def install
    bin.install "caliper"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/caliper --version")
  end
end
