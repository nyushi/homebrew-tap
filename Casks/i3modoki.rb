cask "i3modoki" do
  version "1.0.9"
  sha256 "447eede42e3e023973d29e3eaa956f42733752f11d53ac820f1102ef00309a97"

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
