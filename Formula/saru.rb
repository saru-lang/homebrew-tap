class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.8.1/saru-0.8.1-macos-arm64.tar.gz"
      sha256 "8b30b6cae6aa3997b9fee0769d9db6b4923f82e82d79e6398bc13ceb6ff5134f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.8.1/saru-0.8.1-linux-arm64.tar.gz"
      sha256 "ec41b0535fa27f9881cecac8a1b332c9c6039903649b855910d9536d9b085370"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.8.1/saru-0.8.1-linux-x86-64.tar.gz"
      sha256 "7f7babf754301eb3cd474c06758c3c21be98a0732368dca7da8362ca9d4d5184"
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
