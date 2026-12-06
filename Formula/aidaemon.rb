class Aidaemon < Formula
  desc "Personal AI agent daemon with tool use, MCP integration, and persistent memory"
  homepage "https://aidaemon.ai/"
  license "MIT"
  version "0.29.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/davo20019/aidaemon/releases/download/v0.29.0/aidaemon-macos-aarch64.tar.gz"
      sha256 "edff84f4bb6bcef7a9960bca9a434895f397c345916152a15d84c722d0023e73"
    else
      url "https://github.com/davo20019/aidaemon/releases/download/v0.29.0/aidaemon-macos-x86_64.tar.gz"
      sha256 "1ab76ebdbd5f56cdde0ed0b5e5c6594ff88178d5042e8d618755363360f8d38a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/davo20019/aidaemon/releases/download/v0.29.0/aidaemon-linux-aarch64.tar.gz"
      sha256 "82023aad45d233ba854d552dd2b8851b959f84a6cce4e5880d3136c02e2d242a"
    else
      url "https://github.com/davo20019/aidaemon/releases/download/v0.29.0/aidaemon-linux-x86_64.tar.gz"
      sha256 "1fa1f3b5bbfe9d51c2d14411557ef956fef03a16c0c7fe335d0c5b9a39d6bd85"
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
