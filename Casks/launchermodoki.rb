cask "launchermodoki" do
  version "0.3.5"
  sha256 "3a46b9ce73d56f58de02dd0ffe4120df8d16970ff01e627e327895fef5acd992"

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
