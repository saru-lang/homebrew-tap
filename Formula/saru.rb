class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.8.6/saru-0.8.6-macos-arm64.tar.gz"
      sha256 "1767e155d42c33b5a769faacde3b0fd4eb8643041e2ec6d52ca06f7d479f088c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.8.6/saru-0.8.6-linux-arm64.tar.gz"
      sha256 "2ec428c0e09667b23fa04a7002881da68a9d3cda1b9c333984b29d532fc81322"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.8.6/saru-0.8.6-linux-x86-64.tar.gz"
      sha256 "3d3ed5383e5b1e6b8c58aa163afb645ac7414b3343dc1e2db4c2f3c7b1002562"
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
