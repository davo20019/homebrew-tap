class Aidaemon < Formula
  desc "Personal AI agent daemon with tool use, MCP integration, and persistent memory"
  homepage "https://aidaemon.ai/"
  license "MIT"
  version "0.27.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/davo20019/aidaemon/releases/download/v0.27.2/aidaemon-macos-aarch64.tar.gz"
      sha256 "bb713beb762862994ba656d1e4d122fcf8f77675fb54ca65feccd38c0514ea17"
    else
      url "https://github.com/davo20019/aidaemon/releases/download/v0.27.2/aidaemon-macos-x86_64.tar.gz"
      sha256 "238ccd7aea26fc41167185407c42521c20a92adb133bcc4bd72316e4bf75016e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/davo20019/aidaemon/releases/download/v0.27.2/aidaemon-linux-aarch64.tar.gz"
      sha256 "9a1164d0f07a1a938affd711643a754bb70d286c89727edf3b06ad156876dfa4"
    else
      url "https://github.com/davo20019/aidaemon/releases/download/v0.27.2/aidaemon-linux-x86_64.tar.gz"
      sha256 "fc7c96c592503a610beb27a4f1a792585cbe9a2916d21b1ac63330610010f861"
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
