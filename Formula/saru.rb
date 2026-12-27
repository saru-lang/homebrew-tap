class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.4.1/saru-0.4.1-macos-arm64.tar.gz"
      sha256 "bb3f39f1fb1941fb00c15ab090ec3222ccc4d34285a7f5db218cfa91f1601efb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.4.1/saru-0.4.1-linux-arm64.tar.gz"
      sha256 "3c7e39a596e5d2dc8570c9309ed58382e075060caf24b13018e21bc097d4d9e9"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.4.1/saru-0.4.1-linux-x86-64.tar.gz"
      sha256 "6d995f0a22cc96b909e6d04c361ef579dd66d3026b9722c54de774cb0b32b487"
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
