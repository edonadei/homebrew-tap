class Caliper < Formula
  desc "A lightweight evaluation harness for agent skills"
  homepage "https://github.com/edonadei/caliper"
  version "0.27.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/edonadei/caliper/releases/download/v0.27.5/caliper-aarch64-apple-darwin.tar.gz"
      sha256 "98808160f231aa88c97888ef83d5068b888412542b72b627fa60aab20ed96db2"
    end

    on_intel do
      url "https://github.com/edonadei/caliper/releases/download/v0.27.5/caliper-x86_64-apple-darwin.tar.gz"
      sha256 "56623b4aa0600806bdafc343268e98d1155a7bd2ed8227561125d108e3adb678"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edonadei/caliper/releases/download/v0.27.5/caliper-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e793ca5412af3bb5df2069113c34bdb7f49fee725c764d43223fb746c0342ee4"
    end

    on_intel do
      url "https://github.com/edonadei/caliper/releases/download/v0.27.5/caliper-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6ac7624e44badb6a9f33c24e2ca9cbc1f8baf0eedbe611a0a6a18f6388f8eae4"
    end
  end

  def install
    bin.install "caliper"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/caliper --version")
  end
end
