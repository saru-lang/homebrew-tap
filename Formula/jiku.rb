class Jiku < Formula
  desc "Queries and changes JSON on the command line, after jq"
  homepage "https://github.com/saru-lang/jiku"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.9.0/jiku-0.9.0-macos-arm64.tar.gz"
      sha256 "49c7b75ca0fc50d8b9db79d3393ebbc56f83929ea29b792e5d68884633782b5c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.9.0/jiku-0.9.0-linux-arm64.tar.gz"
      sha256 "e4a73ea8756fb488904c97e0d1f56b115914467967e27f2b19c8ced4e8e712f5"
    end
    on_intel do
      url "https://github.com/saru-lang/jiku/releases/download/v0.9.0/jiku-0.9.0-linux-x86-64.tar.gz"
      sha256 "3d62abc4106608e38076159da485bbdae72fadcf30c4b3779a046402dab7b41d"
    end
  end

  def install
    bin.install "jiku"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jiku .a", '{"a":2}', 0)
  end
end
