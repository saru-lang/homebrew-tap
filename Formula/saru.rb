class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.8.0/saru-0.8.0-macos-arm64.tar.gz"
      sha256 "bf7d647b2a24170481ae3b684168520eef6ebe3ee47af5c0b5f9076ecc819cf1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.8.0/saru-0.8.0-linux-arm64.tar.gz"
      sha256 "b9097f9b8b26e03d99b4c0a17799c76a56f2c1cf2cf00e73bbac8299b8bb108d"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.8.0/saru-0.8.0-linux-x86-64.tar.gz"
      sha256 "e6325531cdf08592018d3b6cd6ebc27bfb2bdc1385e8c0f95f19befbb42b4430"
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
