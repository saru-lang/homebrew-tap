class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.4.3/saru-0.4.3-macos-arm64.tar.gz"
      sha256 "32123205c970a4a80718bcffb9addf4a4d7dfa8fe96432276dc7cac40a78f13c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.4.3/saru-0.4.3-linux-arm64.tar.gz"
      sha256 "8d70a3b11ff21dab5d258d992064a55165db7b17010cebc641ed7bcf23e465cb"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.4.3/saru-0.4.3-linux-x86-64.tar.gz"
      sha256 "874685ef731481a9bb202af851605960cd0059060f53f63560a7f043cb92204e"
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
