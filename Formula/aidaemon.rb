class Aidaemon < Formula
  desc "Personal AI agent daemon with tool use, MCP integration, and persistent memory"
  homepage "https://aidaemon.ai/"
  license "MIT"
  version "0.27.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/davo20019/aidaemon/releases/download/v0.27.0/aidaemon-macos-aarch64.tar.gz"
      sha256 "bd2808397600ec2d307133b32f975e9114f51b28fbdee950be203319020da0d0"
    else
      url "https://github.com/davo20019/aidaemon/releases/download/v0.27.0/aidaemon-macos-x86_64.tar.gz"
      sha256 "d9aec943a5172300df72629210fac172c8fc4117f2ca7ea6325f1f268f0b7278"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/davo20019/aidaemon/releases/download/v0.27.0/aidaemon-linux-aarch64.tar.gz"
      sha256 "5a73821c41439e9707d197fa52ad294d96575acb23db3911ac4ea6a7aadd51be"
    else
      url "https://github.com/davo20019/aidaemon/releases/download/v0.27.0/aidaemon-linux-x86_64.tar.gz"
      sha256 "b7a9398c6c1be6c29c464f980f6b758690e24eb6c6791cd8a1e6fe8ee563446e"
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
