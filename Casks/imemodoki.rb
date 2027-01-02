cask "imemodoki" do
  version "0.4.3"
  sha256 "163ed739930cf41a698a3c656c909235ea59c42d317f029e2c088d9e477e059c"

  url "https://github.com/nyushi/imemodoki/releases/download/v#{version}/Imemodoki-#{version}-macOS-arm64.zip"
  name "Imemodoki"
  desc "Japanese input method with live conversion and local MCP integration"
  homepage "https://github.com/nyushi/imemodoki"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  input_method "Imemodoki.app"

  caveats <<~EOS
    This build uses Apple Development signing and is not notarized. macOS may block first launch.
    After a direct brew install or upgrade, register and restart the IME:
      "$HOME/Library/Input Methods/Imemodoki.app/Contents/MacOS/Imemodoki" --setup
    For future updates with setup included, use: brew imemodoki-update
    Finish composing before upgrading. Switch input sources before uninstalling.
    On macOS 26+, hold either Option key for Japanese dictation, including in ABC.
    Microphone permission may be requested again after upgrades.
    The optional MCP server uses stdio and does not listen on a network port.
  EOS
end
