cask "imemodoki" do
  version "0.3.0"
  sha256 "df906736c81c081c9226a17f06e1e4fe2305a3a4688589d21d18dcc4d4aaf141"

  url "https://github.com/nyushi/imemodoki/releases/download/v#{version}/Imemodoki-#{version}-macOS-arm64.zip"
  name "Imemodoki"
  desc "Japanese input method with live conversion and local MCP integration"
  homepage "https://github.com/nyushi/imemodoki"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  input_method "Imemodoki.app"

  caveats <<~EOS
    This build is ad-hoc signed and not notarized. macOS may block first launch.
    After a direct brew install or upgrade, register and restart the IME:
      "$HOME/Library/Input Methods/Imemodoki.app/Contents/MacOS/Imemodoki" --setup
    For future updates with setup included, use: brew imemodoki-update
    Finish composing before upgrading. Switch input sources before uninstalling.
    On macOS 26+, hold either Option key for Japanese dictation. In ABC, hold left Option.
    Microphone permission may be requested again after upgrades.
    The optional MCP server uses stdio and does not listen on a network port.
  EOS
end
