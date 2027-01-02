cask "launchermodoki" do
  version "0.3.3"
  sha256 "74b7c695ec70951fc01bde7f09b52d7b9998f9f717ba9dca68951a4e2b98a2db"

  url "https://github.com/nyushi/launchermodoki/releases/download/v#{version}/LauncherModoki-#{version}-macOS-arm64.zip"
  name "LauncherModoki"
  desc "Keyboard-driven app launcher with a cached application list"
  homepage "https://github.com/nyushi/launchermodoki"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "LauncherModoki.app"

  caveats <<~EOS
    This build uses Apple Development signing and is not notarized. macOS may block first launch.
    Free Command-Space in Spotlight or other apps before using this shortcut.
  EOS
end
