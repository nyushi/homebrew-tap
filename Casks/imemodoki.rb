cask "imemodoki" do
  version "0.5.1"
  sha256 "c5f75bfdc42963c541b846757983afcccddf6d08aa19dd4a31104ff27494bdf6"

  url "https://github.com/nyushi/imemodoki/releases/download/v#{version}/Imemodoki-#{version}-macOS-arm64.zip"
  name "Imemodoki"
  desc "Japanese input method with live conversion and local MCP integration"
  homepage "https://github.com/nyushi/imemodoki"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  input_method "Imemodoki.app"

  caveats <<~EOS
    This build uses an Apple signing certificate but is not notarized. macOS may block first launch.
    After a direct brew install or upgrade, register and restart the IME:
      "$HOME/Library/Input Methods/Imemodoki.app/Contents/MacOS/Imemodoki" --setup
    For future updates with setup included, use: brew imemodoki-update
    Finish composing before upgrading. Switch input sources before uninstalling.
    On macOS 26+, hold either Option key for Japanese dictation, including in ABC.
    Microphone permission may be requested again after upgrades.
    The optional MCP server uses stdio and does not listen on a network port.
  EOS
end
