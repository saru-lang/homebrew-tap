class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.4.0/saru-0.4.0-macos-arm64.tar.gz"
      sha256 "04f0540082e2e6c6a800f22e947b086248c4aafbf44bf74d687d321ea2d9bd6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.4.0/saru-0.4.0-linux-arm64.tar.gz"
      sha256 "80d2e26f5aba64717d30cd32c55d95e8fd7d47e7e2e5baef02ad424b360bf129"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.4.0/saru-0.4.0-linux-x86-64.tar.gz"
      sha256 "0463c9486481933704bafdcf969d5b9d97e98d72e1b00dffa8e90e641a2acb1c"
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
