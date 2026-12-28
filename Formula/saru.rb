class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.4.4/saru-0.4.4-macos-arm64.tar.gz"
      sha256 "45122bdd0aeae7046c87197d12832f991bd203aa2b62666af4156eb7136210e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.4.4/saru-0.4.4-linux-arm64.tar.gz"
      sha256 "5d2d484aac46be42798fa77ccfcdf0e14a608b8e1e89f0e098478b46964752db"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.4.4/saru-0.4.4-linux-x86-64.tar.gz"
      sha256 "95363ca7cbc2506879601d61e23ee652a8a53e2a6c75f45a16ff518d4b9fdf30"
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
