class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.8.3/saru-0.8.3-macos-arm64.tar.gz"
      sha256 "bc1fc60e74f2ebbf281db773921f8711b98a07c9a3eff20175e5a71b50033327"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.8.3/saru-0.8.3-linux-arm64.tar.gz"
      sha256 "ffe8ac1b2bdea8672f2e769281d7db80dc6d1912d8a927bc1503030a9223a1c1"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.8.3/saru-0.8.3-linux-x86-64.tar.gz"
      sha256 "b44a6f84e26bc3177b78c58623fc52f1af8e85879b4914d9bccecb09c9ad6b0d"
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
