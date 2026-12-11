class Caliper < Formula
  desc "A lightweight evaluation harness for agent skills"
  homepage "https://github.com/edonadei/caliper"
  version "0.27.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/edonadei/caliper/releases/download/v0.27.4/caliper-aarch64-apple-darwin.tar.gz"
      sha256 "3067710e723988eabc530781ea64ca67589266378e8a7e6b1308d3d531856cb3"
    end

    on_intel do
      url "https://github.com/edonadei/caliper/releases/download/v0.27.4/caliper-x86_64-apple-darwin.tar.gz"
      sha256 "2f2ffa2c83987f48035657bd25a30256b7d98e3b35a4bc2ecfd4e95422c25151"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edonadei/caliper/releases/download/v0.27.4/caliper-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d0cdfbd1bc82df0eec813af4aa37f3e22c5201dc80bb290fe0397718c9b2ed89"
    end

    on_intel do
      url "https://github.com/edonadei/caliper/releases/download/v0.27.4/caliper-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4e35b4bb64d86ad9dc47cd458990f862790fa03ce09a4c718309b3e8f041a4c1"
    end
  end

  def install
    bin.install "caliper"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/caliper --version")
  end
end
