cask "displaymanagermodoki" do
  version "0.1.1"
  sha256 "1afb5c91cfa0031afed5f20df9a9a23c46c4b51e9a438f9c7bc519ff725b5a9b"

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
