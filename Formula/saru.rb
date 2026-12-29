class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.7.0/saru-0.7.0-macos-arm64.tar.gz"
      sha256 "2afba50d9e07064ae09bba657c027397a16cad0b7418b26f639e25b0695b40b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.7.0/saru-0.7.0-linux-arm64.tar.gz"
      sha256 "69f94cd8c5d467d7c449b71a14e4cb2c125cb1a8e13ed30db30402c1b82fd5fa"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.7.0/saru-0.7.0-linux-x86-64.tar.gz"
      sha256 "821a7bcf926bd2aaf38466a4d6458d51c3a906a2db71c44f4df26e3ea8ea9d17"
    end
  end

  def install
    bin.install "saru"
    pkgshare.install "skills"
  end

  def caveats
    <<~EOS
      The skill that teaches Saru to an agent is in
        #{opt_pkgshare}/skills/saru
    EOS
  end

  test do
    (testpath/"hello/main.sa").write <<~SARU
      use std::os

      fn main(args: List[bytes]) -> int:
          return 0 if os.stdout().write("Hello from Saru\\n") is Ok else 1
    SARU
    assert_equal "Hello from Saru\n", shell_output("#{bin}/saru run hello 2>/dev/null")
  end
end
