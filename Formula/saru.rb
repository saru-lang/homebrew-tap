class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.7.1/saru-0.7.1-macos-arm64.tar.gz"
      sha256 "de60bf23af3a7e9af9c80a02aa8975ed748f61debf2cae621628fc92b7b41de5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.7.1/saru-0.7.1-linux-arm64.tar.gz"
      sha256 "5d63aae9f9313adb8c1623826f07ed52f13cd4ed9e3b2bdb9f60c89f53f38841"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.7.1/saru-0.7.1-linux-x86-64.tar.gz"
      sha256 "273543e2eac53998788812f7217827e16a6a5eeb2351e4e5eac0247ff5e6df0d"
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
