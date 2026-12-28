cask "i3modoki" do
  version "1.0.1"
  sha256 "19b8b87c6a720d903f3263b528aab0ee43b5dba2b3d0e2bb7993bed4dbbab69d"

  url "https://github.com/nyushi/i3modoki/releases/download/v#{version}/i3modoki-#{version}-macOS-arm64.zip"
  name "i3modoki"
  desc "Tiling window manager with ten virtual workspaces"
  homepage "https://github.com/nyushi/i3modoki"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "i3modoki.app"

  caveats <<~EOS
    This build is ad-hoc signed and not notarized. macOS may block first launch.
    Quit other window managers before launching i3modoki.
    Grant Accessibility access when prompted. Tiling starts automatically.
  EOS
end
