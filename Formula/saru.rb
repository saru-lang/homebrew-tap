class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.4.5/saru-0.4.5-macos-arm64.tar.gz"
      sha256 "035ba385079a4cf333335447b47262b2ea12e9d73510253462ce69d87fb1d85a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.4.5/saru-0.4.5-linux-arm64.tar.gz"
      sha256 "6ff1e863d3803a87d0fd658e0da915e1570313f7ade688ca9af1d49e10e5ee3d"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.4.5/saru-0.4.5-linux-x86-64.tar.gz"
      sha256 "a07272a4ea9fd64a0792e323368fc755762b0a7293babcf745a0c906a747b4f2"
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
