cask "keysoundmodoki" do
  version "0.1.0"
  sha256 "caded3d11cf2f12d20c270c78968996d3115b212219299491b46e18e0ac83735"

  url "https://github.com/nyushi/keysoundmodoki/releases/download/v#{version}/KeySoundModoki-#{version}-macOS-arm64.zip"
  name "KeySoundModoki"
  desc "Menu bar utility that plays sounds on key presses"
  homepage "https://github.com/nyushi/keysoundmodoki"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "KeySoundModoki.app"

  caveats <<~EOS
    This build uses Apple Development signing and is not notarized.
    Allow Input Monitoring in System Settings to play sounds on key presses.
    Upgrading from the older ad hoc signed app may require granting that permission again.
    Quit any older local KeySoundModoki or other keystroke sound app before launching.
    Imported personal sound packs stay in Application Support and are not distributed.
  EOS
end
