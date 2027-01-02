cask "i3modoki" do
  version "1.0.15"
  sha256 "4d3e57a5d1ff9105e5705179db8db0addbfe675b3994577f8dfe16132ef08b92"

  url "https://github.com/nyushi/i3modoki/releases/download/v#{version}/i3modoki-#{version}-macOS-arm64.zip"
  name "i3modoki"
  desc "Tiling window manager with ten virtual workspaces"
  homepage "https://github.com/nyushi/i3modoki"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "i3modoki.app"

  caveats <<~EOS
    This build uses Apple Development signing and is not notarized. macOS may block first launch.
    Quit other window managers before launching i3modoki.
    Follow the in-app Accessibility permission guide if access is missing.
    The guide detects permission changes automatically. Tiling starts when enabled.
    Upgrading from 1.0.3 or earlier may require granting Accessibility access again.
  EOS
end
