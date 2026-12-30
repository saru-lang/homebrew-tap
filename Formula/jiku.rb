class Jiku < Formula
  desc "Queries and changes JSON on the command line, after jq"
  homepage "https://github.com/saru-lang/jiku"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.14.0/jiku-0.14.0-macos-arm64.tar.gz"
      sha256 "2462d02929a936deb8aa922d4355e0252ddca37e6d0eb915390e19f816c8f1e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.14.0/jiku-0.14.0-linux-arm64.tar.gz"
      sha256 "a15641d49369f3833b5eb7f7ba6ed175831a77ed6560abacf5b685c18547a425"
    end
    on_intel do
      url "https://github.com/saru-lang/jiku/releases/download/v0.14.0/jiku-0.14.0-linux-x86-64.tar.gz"
      sha256 "75b6e3dc51c67b5ef70510be79efea74659713bdfff529577229b34d9aa1936b"
    end
  end

  def install
    bin.install "jiku"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jiku .a", '{"a":2}', 0)
  end
end
