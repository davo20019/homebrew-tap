class Aidaemon < Formula
  desc "Personal AI agent daemon with tool use, MCP integration, and persistent memory"
  homepage "https://aidaemon.ai/"
  license "MIT"
  version "0.30.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/davo20019/aidaemon/releases/download/v0.30.0/aidaemon-macos-aarch64.tar.gz"
      sha256 "8918137ea264204bf16009c5d49a0b94dfae65bba3b46129d1f28713c1458ede"
    else
      url "https://github.com/davo20019/aidaemon/releases/download/v0.30.0/aidaemon-macos-x86_64.tar.gz"
      sha256 "0cfe3b5fcce83ea2bb8820901706aa1b9d2a4dedb5c22440af782b3aa1726605"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/davo20019/aidaemon/releases/download/v0.30.0/aidaemon-linux-aarch64.tar.gz"
      sha256 "e2c09c331e541db9ab727a7ee6dfd08480681d758fe53d22a883f38a50168564"
    else
      url "https://github.com/davo20019/aidaemon/releases/download/v0.30.0/aidaemon-linux-x86_64.tar.gz"
      sha256 "28c643605483bd81e8157001d69bfcfa55e6b09b775d9822fe2f3b99afcb0037"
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
