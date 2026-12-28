class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.4.6/saru-0.4.6-macos-arm64.tar.gz"
      sha256 "25ac21f31537edbe3e1c413fcecb5897b5e1720cd4fa8a384cf0b49dda37ca05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.4.6/saru-0.4.6-linux-arm64.tar.gz"
      sha256 "97ee4cc1545eb0e40d74469017c9349f96b2199336a3ada70bfbf36868b208d6"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.4.6/saru-0.4.6-linux-x86-64.tar.gz"
      sha256 "bc95edfa5234965b2625100de645f97b33ed7acb489ebc33f08247ab9ce693ca"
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
