cask "i3modoki" do
  version "1.0.0"
  sha256 "f0d9570b83c6ba8216789adb90878a53d1287e2d2e172d6123f54322a31c9cb7"

  url "https://github.com/nyushi/i3modoki/releases/download/v#{version}/i3modoki-#{version}-macOS-arm64.zip"
  name "i3modoki"
  desc "Tiling window manager with ten virtual workspaces"
  homepage "https://github.com/nyushi/i3modoki"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "i3modoki.app"

  caveats <<~EOS
    This build is ad-hoc signed and not notarized. macOS may block first launch.
    Quit other window managers before launching i3modoki.
    Grant Accessibility access when prompted. Tiling starts automatically.
  EOS
end
