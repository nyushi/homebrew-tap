cask "displaymanagermodoki" do
  version "0.1.3"
  sha256 "89e6400cf857bd2de27a2e505fd8ad612c81d722b2a842783ff86b6b92b64797"

  url "https://github.com/nyushi/displaymanagermodoki/releases/download/v#{version}/displaymanagermodoki-#{version}-macOS-arm64.zip"
  name "DisplayManagerModoki"
  desc "Menu bar utility for display resolution, brightness, and on/off control"
  homepage "https://github.com/nyushi/displaymanagermodoki"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "DisplayManagerModoki.app"

  caveats <<~EOS
    This build uses Apple Development signing and is not notarized. macOS may block first launch.
    Display switching and hardware brightness depend on macOS private APIs and hardware.
    The last active display cannot be disabled. Quit the older local DisplayManager before launching.
  EOS
end
