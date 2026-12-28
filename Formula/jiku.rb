class Jiku < Formula
  desc "Queries and changes JSON on the command line, after jq"
  homepage "https://github.com/saru-lang/jiku"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.7.0/jiku-0.7.0-macos-arm64.tar.gz"
      sha256 "a8da083a95d3dd843d1e97069bfe391f73fe540ef2eef6c0386054f42fae27b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.7.0/jiku-0.7.0-linux-arm64.tar.gz"
      sha256 "81458cb1300328a5a219510c2b35415d0a97a947b2a98645f0afd9ec31b605ba"
    end
    on_intel do
      url "https://github.com/saru-lang/jiku/releases/download/v0.7.0/jiku-0.7.0-linux-x86-64.tar.gz"
      sha256 "eb7ecf248ee80093f5468a92f9e2501040a818c00adb2d24a79a7cd5188bfd69"
    end
  end

  def install
    bin.install "jiku"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jiku .a", '{"a":2}', 0)
  end
end
