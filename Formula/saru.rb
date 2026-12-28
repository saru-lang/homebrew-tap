class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.6.1/saru-0.6.1-macos-arm64.tar.gz"
      sha256 "f2e734fbb02a3bdf96ed3b3c14d9573380f8fd77d36efe31501a8b9cec663d5c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.6.1/saru-0.6.1-linux-arm64.tar.gz"
      sha256 "fc2c5dace48b522e0ee760494ca7c4704a89c875d09c37246d10fc18ab02f2ad"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.6.1/saru-0.6.1-linux-x86-64.tar.gz"
      sha256 "61719a54180714aa2f24bfb86ec309c71a0b6e0b61933570dc4ab59039dbde61"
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
