cask "imemodoki" do
  version "0.4.2"
  sha256 "b37be5d7b7b0648b6e615cfa43cf22b622033664c7635dc2f1208cb25508099c"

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
