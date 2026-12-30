class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.8.2/saru-0.8.2-macos-arm64.tar.gz"
      sha256 "23c3876cffc06a453e57b45181ada29d9dff35e838ae02711d1ef7a52d1afcdd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.8.2/saru-0.8.2-linux-arm64.tar.gz"
      sha256 "4893e3c01813e85b2e3854122475844888dc626bd66b7c3f6491ff380df909c8"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.8.2/saru-0.8.2-linux-x86-64.tar.gz"
      sha256 "127878d10ec27fea20e347a59c3e1bbff16b5a833f4b57f1d286440124d07f7e"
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
