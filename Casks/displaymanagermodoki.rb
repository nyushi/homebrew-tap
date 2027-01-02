cask "displaymanagermodoki" do
  version "0.1.2"
  sha256 "6d2c5ba2b51642812a9a24376b5517e46e89311ff4690138c7cd4fe74fcedb2d"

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
