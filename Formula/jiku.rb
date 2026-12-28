class Jiku < Formula
  desc "Queries and changes JSON on the command line, after jq"
  homepage "https://github.com/saru-lang/jiku"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.8.0/jiku-0.8.0-macos-arm64.tar.gz"
      sha256 "1baca55fa6bf60669e61e8cdc7ec3cdd7c89eaeb17b724e2a71abdd153de4c48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.8.0/jiku-0.8.0-linux-arm64.tar.gz"
      sha256 "42b7bff4d845960602eb55495e62c312200999bda15eebd4c765804caf15ce22"
    end
    on_intel do
      url "https://github.com/saru-lang/jiku/releases/download/v0.8.0/jiku-0.8.0-linux-x86-64.tar.gz"
      sha256 "bb98d6223cb0bf6d9d1e54f935fe22cc38dd7443de5e7ea3f89578e6cc3c8db7"
    end
  end

  def install
    bin.install "jiku"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jiku .a", '{"a":2}', 0)
  end
end
