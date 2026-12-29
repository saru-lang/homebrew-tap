class Jiku < Formula
  desc "Queries and changes JSON on the command line, after jq"
  homepage "https://github.com/saru-lang/jiku"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.10.0/jiku-0.10.0-macos-arm64.tar.gz"
      sha256 "58ee2c26843fb3b828e93e3403b6dfaf8f0dd4de072de75f9f4333a0ff95311e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.10.0/jiku-0.10.0-linux-arm64.tar.gz"
      sha256 "7e9f244a57ae89fe19ddbbbc92924aa0b6249b847aea6f2addde322823244352"
    end
    on_intel do
      url "https://github.com/saru-lang/jiku/releases/download/v0.10.0/jiku-0.10.0-linux-x86-64.tar.gz"
      sha256 "f0f8ca131400d69669b83f7bfd154179506036033a10435cc06883f2dac26c09"
    end
  end

  def install
    bin.install "jiku"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jiku .a", '{"a":2}', 0)
  end
end
