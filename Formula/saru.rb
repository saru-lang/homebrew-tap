class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.5.0/saru-0.5.0-macos-arm64.tar.gz"
      sha256 "918676b77fd39cb1fa0cac23a0d9bea1dd4cd0f17be6e5ac2506cd7700c90022"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.5.0/saru-0.5.0-linux-arm64.tar.gz"
      sha256 "2d157209e0eb85da404bf009c0bc02fa7b8143d8c823a9143730b1084d7a7483"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.5.0/saru-0.5.0-linux-x86-64.tar.gz"
      sha256 "dc7f08ab2a56d43c705b79fe022187db4ad78f7726a898abb3c6ec0604c9da66"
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
