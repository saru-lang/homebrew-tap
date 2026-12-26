class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.2.0/saru-0.2.0-macos-arm64.tar.gz"
      sha256 "51167b6b7a74a2f91112a3b8e99d9c80802d13e0e0bfffca9ac1a7d32c1e8984"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.2.0/saru-0.2.0-linux-arm64.tar.gz"
      sha256 "f3e2262700bfac628003f6984dd05d989362090fbf2f072b8486316c6b5b2938"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.2.0/saru-0.2.0-linux-x86-64.tar.gz"
      sha256 "877d89e55f6b73a4a127d06933aa9c652f80475fd1c3c3cc6809e53cc9cdcdb3"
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
