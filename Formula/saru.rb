class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.8.4/saru-0.8.4-macos-arm64.tar.gz"
      sha256 "f0466ba6e0049d62227fd26dd7a52c55e219cea72dcb84f2b3ecf2837e2b3b46"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.8.4/saru-0.8.4-linux-arm64.tar.gz"
      sha256 "4d2398054d00b0bef0e80221e7c6ba6a2287486f298b40209996854b0e914ee4"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.8.4/saru-0.8.4-linux-x86-64.tar.gz"
      sha256 "b87ed3e6dadf0e953e64ad3dfa9f3b3513e3281070f0a6d3736edeca3b43b57d"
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
