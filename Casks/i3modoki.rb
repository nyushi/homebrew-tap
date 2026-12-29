cask "i3modoki" do
  version "1.0.4"
  sha256 "f7fb545e855c6442a6fed1cb7a6a90bd648944e4a115e79f270910dcb02cf9c0"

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
    Upgrading from 1.0.3 or earlier may require granting Accessibility access again. Tiling starts automatically.
  EOS
end
