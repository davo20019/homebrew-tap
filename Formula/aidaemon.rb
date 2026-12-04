class Aidaemon < Formula
  desc "Personal AI agent daemon with tool use, MCP integration, and persistent memory"
  homepage "https://aidaemon.ai/"
  license "MIT"
  version "0.28.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/davo20019/aidaemon/releases/download/v0.28.0/aidaemon-macos-aarch64.tar.gz"
      sha256 "7c6d1ecfc89dc62f54ad934fa1748f7fad3706464b258bac033bf032e5b68e9d"
    else
      url "https://github.com/davo20019/aidaemon/releases/download/v0.28.0/aidaemon-macos-x86_64.tar.gz"
      sha256 "0e13cff3d70bce87e0c12ae00aff772567e7aef4461b3fa3d9ee979b7717438d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/davo20019/aidaemon/releases/download/v0.28.0/aidaemon-linux-aarch64.tar.gz"
      sha256 "529100476520a0f1d748389e0b8e5e00217662e8f103875dd1cbd6ba4693d9a2"
    else
      url "https://github.com/davo20019/aidaemon/releases/download/v0.28.0/aidaemon-linux-x86_64.tar.gz"
      sha256 "7c64952d37681516182de15e82047a318965bf56714a5ea671b056e5cea04328"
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
