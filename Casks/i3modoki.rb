cask "i3modoki" do
  version "1.0.8"
  sha256 "ba7f698c663bcae857a03eb4258f08bcb249595782190b3c2059ecf434ebc0f9"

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
