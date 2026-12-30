class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.8.5/saru-0.8.5-macos-arm64.tar.gz"
      sha256 "6e8e9ce8b2edc93695e03e4a4ecc356b3dcecf1906837cd703e80408c25a810e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.8.5/saru-0.8.5-linux-arm64.tar.gz"
      sha256 "cd58d84eaa4d465e56babb7fe0d3840009f02f64b6a4acb62b4a1461085cdda7"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.8.5/saru-0.8.5-linux-x86-64.tar.gz"
      sha256 "5fbc29aa028489b3fa3e1f6892b0d13789890e51b057bc6b44445ce33de53cc0"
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
