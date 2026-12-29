cask "i3modoki" do
  version "1.0.7"
  sha256 "84066c7ccccfd9e15e12f71d0bba9b12cee7e32359f86c59aeb14ba87be6330b"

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
