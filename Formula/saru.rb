class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.4.2/saru-0.4.2-macos-arm64.tar.gz"
      sha256 "434d57353ba5a22efe271c4df0fbf386a3bc732e312430837b88459faf112978"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.4.2/saru-0.4.2-linux-arm64.tar.gz"
      sha256 "d76658be5ec95b2aaa2f70b01fe6e6b1f6b625d801fff6b00763dcceaee274ee"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.4.2/saru-0.4.2-linux-x86-64.tar.gz"
      sha256 "b2bb18fb0be32306525097e56e7fd1909df67a82e1c291d6a0db77d151cd3b6b"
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
