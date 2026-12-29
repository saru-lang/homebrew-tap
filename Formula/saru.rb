class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.7.2/saru-0.7.2-macos-arm64.tar.gz"
      sha256 "e95af03bd00285714d66e437c05056e5e0fe64a3ff2a8a310fda5370eb31e461"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.7.2/saru-0.7.2-linux-arm64.tar.gz"
      sha256 "662bccec70a5c25a0fbfac51bd549342923fce8a3c8101a5bf0138b044818ac0"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.7.2/saru-0.7.2-linux-x86-64.tar.gz"
      sha256 "6e3b0636d1d3a8a2625dbadf08d217ca0fc123d2287f521e1118c6a39b98ab5a"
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
