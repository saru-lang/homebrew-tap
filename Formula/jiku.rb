class Jiku < Formula
  desc "Queries and changes JSON on the command line, after jq"
  homepage "https://github.com/saru-lang/jiku"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.14.1/jiku-0.14.1-macos-arm64.tar.gz"
      sha256 "f191d8ee316ad01a1695092c6dec7b7ff36cfacddb625ebdabf21643e2da4452"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.14.1/jiku-0.14.1-linux-arm64.tar.gz"
      sha256 "c6380b2e209fbcfa36d7da2b5a83a15f4f895518582ba3086f9d9c0aa2b58f86"
    end
    on_intel do
      url "https://github.com/saru-lang/jiku/releases/download/v0.14.1/jiku-0.14.1-linux-x86-64.tar.gz"
      sha256 "308fd308ad6bfad832e4e94c4ef47adcb0218dae5c5b98aa051f02fbafad3589"
    end
  end

  def install
    bin.install "jiku"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jiku .a", '{"a":2}', 0)
  end
end
