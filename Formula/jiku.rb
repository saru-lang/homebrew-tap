class Jiku < Formula
  desc "Queries and changes JSON on the command line, after jq"
  homepage "https://github.com/saru-lang/jiku"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.2.0/jiku-0.2.0-macos-arm64.tar.gz"
      sha256 "859f960a14e960cd4d06e7266d789ffffbafd1b372816c38bdc4b3b296095986"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.2.0/jiku-0.2.0-linux-arm64.tar.gz"
      sha256 "cd83f69386158012285ed750685ffd505b5462be499e3a114520e85820947106"
    end
    on_intel do
      url "https://github.com/saru-lang/jiku/releases/download/v0.2.0/jiku-0.2.0-linux-x86-64.tar.gz"
      sha256 "4b89df78ee2c92bd808dae20f5a908e2a650da403abf5fa0f3502b75dc67c733"
    end
  end

  def install
    bin.install "jiku"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jiku .a", '{"a":2}', 0)
  end
end
