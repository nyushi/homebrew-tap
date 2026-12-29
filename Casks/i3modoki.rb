cask "i3modoki" do
  version "1.0.5"
  sha256 "964b3ad36509c5356f6f13460e4b380bf68c7d9d2b3e2ce148ca09e9bd23996a"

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
