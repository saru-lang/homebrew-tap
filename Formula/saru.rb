class Saru < Formula
  desc "Programming language whose compiler proves what a program promises"
  homepage "https://github.com/saru-lang/saru"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.3.0/saru-0.3.0-macos-arm64.tar.gz"
      sha256 "5f0d6d55c244d841cf88538c53fdbf2e78c8c9286cf7b7b9771f41a8f1f432e4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/saru/releases/download/v0.3.0/saru-0.3.0-linux-arm64.tar.gz"
      sha256 "334f69b2e92533d96158888f01f1fd37025f9ba99dce442fc8e552c9285aae7e"
    end
    on_intel do
      url "https://github.com/saru-lang/saru/releases/download/v0.3.0/saru-0.3.0-linux-x86-64.tar.gz"
      sha256 "b3eeb2269e894b7176ba9af8c0815dd7228256f7e77dc65f62731a1510021848"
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
      use std.os

      fn main(args: List[Bytes]) -> int:
          return 0 if os.output().write("Hello from Saru\\n") is Ok else 1
    SARU
    assert_equal "Hello from Saru\n", shell_output("#{bin}/saru run hello 2>/dev/null")
  end
end
