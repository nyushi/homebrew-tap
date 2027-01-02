cask "launchermodoki" do
  version "0.3.4"
  sha256 "1137d371600aa663a2725ddf1d2078a2db695ebdcded0ff79cf31644e473f90b"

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
