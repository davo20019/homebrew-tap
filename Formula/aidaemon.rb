class Aidaemon < Formula
  desc "Personal AI agent daemon with tool use, MCP integration, and persistent memory"
  homepage "https://aidaemon.ai/"
  license "MIT"
  version "0.27.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/davo20019/aidaemon/releases/download/v0.27.3/aidaemon-macos-aarch64.tar.gz"
      sha256 "8f888de3b80a8186d8962622ae6d81d825937455c04ddc9126c30c0f6b72f66d"
    else
      url "https://github.com/davo20019/aidaemon/releases/download/v0.27.3/aidaemon-macos-x86_64.tar.gz"
      sha256 "bc2f8f962749c37a8f8016d62c6ed0594898ca0826d0cc20b77414bba8aa9ccc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/davo20019/aidaemon/releases/download/v0.27.3/aidaemon-linux-aarch64.tar.gz"
      sha256 "a5dff186b145a289338986f4013e2c0a2c0423b9ec8f26bf6457bd711d64a50a"
    else
      url "https://github.com/davo20019/aidaemon/releases/download/v0.27.3/aidaemon-linux-x86_64.tar.gz"
      sha256 "8aacbb7aadb7a56d39c17aa74477501edd8256f8a0fc226a67191f2e681617a0"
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
