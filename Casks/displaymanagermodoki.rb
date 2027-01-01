cask "displaymanagermodoki" do
  version "0.1.0"
  sha256 "b2c7a23ce7373538d28e27cb721744aeb768f152bc16247bd6d4088b959b280e"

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
