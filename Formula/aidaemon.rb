class Aidaemon < Formula
  desc "Personal AI agent daemon with tool use, MCP integration, and persistent memory"
  homepage "https://aidaemon.ai/"
  license "MIT"
  version "0.30.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/davo20019/aidaemon/releases/download/v0.30.1/aidaemon-macos-aarch64.tar.gz"
      sha256 "118b27ad1e8cfa69511576f0a39938877010e11ed787ee30702cd654ce3bdc83"
    else
      url "https://github.com/davo20019/aidaemon/releases/download/v0.30.1/aidaemon-macos-x86_64.tar.gz"
      sha256 "d3734891b5be2b97d53d6d6f5bf496f200afda0a328ab5f07c1822cdb4868def"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/davo20019/aidaemon/releases/download/v0.30.1/aidaemon-linux-aarch64.tar.gz"
      sha256 "f8a1698783252bff2bf9848c05369082d50c5980eb3652d64d4d573aca6abd64"
    else
      url "https://github.com/davo20019/aidaemon/releases/download/v0.30.1/aidaemon-linux-x86_64.tar.gz"
      sha256 "a3f6a7837abd8130fbf6d9450560b53f7302945bcf2b34d62b25c36ad828a3d3"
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
