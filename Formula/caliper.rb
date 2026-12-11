class Caliper < Formula
  desc "A lightweight evaluation harness for agent skills"
  homepage "https://github.com/edonadei/caliper"
  version "0.27.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/edonadei/caliper/releases/download/v0.27.3/caliper-aarch64-apple-darwin.tar.gz"
      sha256 "e253a922eb089efcb290080f473c2b97ed3ef32c5ce5b69fe77ebb8947e3e2c9"
    end

    on_intel do
      url "https://github.com/edonadei/caliper/releases/download/v0.27.3/caliper-x86_64-apple-darwin.tar.gz"
      sha256 "f1c00557e6db17ba2236a8632a9b0c4b29d16129d4b0a35900db81bc494a501c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edonadei/caliper/releases/download/v0.27.3/caliper-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "539f0b39199dfefd463842edf9514c9641ec525daf2d9dd9a461f873c71bfddd"
    end

    on_intel do
      url "https://github.com/edonadei/caliper/releases/download/v0.27.3/caliper-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cbcf5f49588f00eca04b53e8f8cac1e67b4c73ba959c0564a06dfefe50a156d7"
    end
  end

  def install
    bin.install "caliper"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/caliper --version")
  end
end
