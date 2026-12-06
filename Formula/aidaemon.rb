class Aidaemon < Formula
  desc "Personal AI agent daemon with tool use, MCP integration, and persistent memory"
  homepage "https://aidaemon.ai/"
  license "MIT"
  version "0.29.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/davo20019/aidaemon/releases/download/v0.29.1/aidaemon-macos-aarch64.tar.gz"
      sha256 "344920fc045d345047bb572a28322257520c6245945d31a74338ed2b9e7b0d04"
    else
      url "https://github.com/davo20019/aidaemon/releases/download/v0.29.1/aidaemon-macos-x86_64.tar.gz"
      sha256 "c6c62b039edba46b91c6d39583919cd62b38704bb91df78731c0681b34e70c85"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/davo20019/aidaemon/releases/download/v0.29.1/aidaemon-linux-aarch64.tar.gz"
      sha256 "12471f95cb1720771fa3b98cf60a12848ff912c262e3af6ceb0933899bfee3d1"
    else
      url "https://github.com/davo20019/aidaemon/releases/download/v0.29.1/aidaemon-linux-x86_64.tar.gz"
      sha256 "fb25dc8f17a57f1c1734c11f28da94b91d82be72bb092a0a2efbcbed6444ca3b"
    end
  end

  def install
    bin.install "aidaemon"
    # The app (`aidaemon app` / `aidaemon tui`); older archives lack it.
    bin.install "aidaemon-app" if File.exist?("aidaemon-app")
  end

  test do
    assert_match "aidaemon", shell_output("#{bin}/aidaemon --version", 0)
  end
end
