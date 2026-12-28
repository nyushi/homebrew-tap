cask "i3modoki" do
  version "1.0.2"
  sha256 "e6c86189b9d847a6ff4c5eb595c84b3e3b497852dcce01463a00ddddb44812b5"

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
