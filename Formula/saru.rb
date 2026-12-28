class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.6.0/saru-0.6.0-macos-arm64.tar.gz"
      sha256 "3ff6afcfbab2230a207b57d66aed0614af79b9dd91ef287b66d5cc871c720521"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.6.0/saru-0.6.0-linux-arm64.tar.gz"
      sha256 "160c5ab286f6b16c79c3fec511b92d5423f58df6bfd3a4b96450ca6589483285"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.6.0/saru-0.6.0-linux-x86-64.tar.gz"
      sha256 "9378a0e7c27765cd74c1644e7bdb3f80df123d7c4bf13c043e44bafd62c49166"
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
