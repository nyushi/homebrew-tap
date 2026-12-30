cask "imemodoki" do
  version "0.2.0"
  sha256 "4310ced7787c582149277a3c488bc7ef89e471e3da71e73c279a8febf936c2b8"

  url "https://github.com/nyushi/imemodoki/releases/download/v#{version}/Imemodoki-#{version}-macOS-arm64.zip"
  name "Imemodoki"
  desc "Japanese input method with live conversion and local MCP integration"
  homepage "https://github.com/nyushi/imemodoki"

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  input_method "Imemodoki.app"

  caveats <<~EOS
    This build is ad-hoc signed and not notarized. macOS may block first launch.
    Log out and back in, then add Imemodoki in System Settings > Keyboard > Input Sources.
    Switch to another input source before upgrading or uninstalling.
    The optional MCP server uses stdio and does not listen on a network port.
  EOS
end
