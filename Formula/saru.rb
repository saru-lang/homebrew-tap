class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.1.0/saru-0.1.0-macos-arm64.tar.gz"
      sha256 "00207f013decda632e9cffd27f6f6e7eaf4429729619e196173a393287d6a119"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.1.0/saru-0.1.0-linux-arm64.tar.gz"
      sha256 "05770871daf394b21ca3503aac9497246adad559a3b12d9ecc56c38798422a2f"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.1.0/saru-0.1.0-linux-x86-64.tar.gz"
      sha256 "385f668c626bf12a943967f24cb9ca06531977c5bf6f4cc2ab5dcd14a3bdaf33"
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
      use std.os

      fn main(args: List[Bytes]) -> int:
          return 0 if os.output().write("Hello from Saru\\n") is Ok else 1
    SARU
    assert_equal "Hello from Saru\n", shell_output("#{bin}/saru run hello 2>/dev/null")
  end
end
