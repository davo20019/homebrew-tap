class Aidaemon < Formula
  desc "Personal AI agent daemon with tool use, MCP integration, and persistent memory"
  homepage "https://aidaemon.ai/"
  license "MIT"
  version "0.26.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/davo20019/aidaemon/releases/download/v0.26.1/aidaemon-macos-aarch64.tar.gz"
      sha256 "215a5f6df30c6ca94b7e9d49807f62d65f86b79069379dd96ebe1f62835d1b1e"
    else
      url "https://github.com/davo20019/aidaemon/releases/download/v0.26.1/aidaemon-macos-x86_64.tar.gz"
      sha256 "cad3dd98e3ef711ec7cd35bac5b532ec9e649bc8bfd8f4e07365b74de6eb0935"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/davo20019/aidaemon/releases/download/v0.26.1/aidaemon-linux-aarch64.tar.gz"
      sha256 "13715469754bc0fff5aac6ebc0a130703f67120717cb9beed88bce12d9b96da7"
    else
      url "https://github.com/davo20019/aidaemon/releases/download/v0.26.1/aidaemon-linux-x86_64.tar.gz"
      sha256 "133c328639102fb3f9cded25412fb69e436fad1f74a8dfae05f601b348f6a843"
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
