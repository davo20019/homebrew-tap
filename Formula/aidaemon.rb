class Aidaemon < Formula
  desc "Personal AI agent daemon with tool use, MCP integration, and persistent memory"
  homepage "https://aidaemon.ai/"
  license "MIT"
  version "0.27.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/davo20019/aidaemon/releases/download/v0.27.1/aidaemon-macos-aarch64.tar.gz"
      sha256 "d0625b7c9306e5edac92d7f187a44c74a296735ef97e5e07a7d1d712859d25e3"
    else
      url "https://github.com/davo20019/aidaemon/releases/download/v0.27.1/aidaemon-macos-x86_64.tar.gz"
      sha256 "a3d0b8538c21d6e85243b75d8beace97eb6f52503ad5db5da3157d8206c8f116"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/davo20019/aidaemon/releases/download/v0.27.1/aidaemon-linux-aarch64.tar.gz"
      sha256 "8989acb2bcb7814ff36dd7f0c136b31ad9f3f4ca6bdc2b0ceb4ed4c16315c454"
    else
      url "https://github.com/davo20019/aidaemon/releases/download/v0.27.1/aidaemon-linux-x86_64.tar.gz"
      sha256 "cec0aa971b27ae57c043513fa6efaee8be8ac69e796900f94d604614bc1a5091"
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
