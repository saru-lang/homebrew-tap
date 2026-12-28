class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.5.1/saru-0.5.1-macos-arm64.tar.gz"
      sha256 "986f8163f910055bee9d37863a807b786ff33e22701fa41b1c7fe33a6694213f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.5.1/saru-0.5.1-linux-arm64.tar.gz"
      sha256 "cf72ff36fe63f229815ae150fc2bdc40b6a3764b47ebf423ec623860c8c47cea"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.5.1/saru-0.5.1-linux-x86-64.tar.gz"
      sha256 "bf06d2500af4438c79a2dee998f4be937726f278cb7bdcd9ce5a3e0dbdf65248"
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
