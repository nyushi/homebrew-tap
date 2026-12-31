cask "launchermodoki" do
  version "0.2.0"
  sha256 "4166e50fc354d74b9c98b63034406d979ef748ee28a55fda6f6609a48fb85517"

  url "https://github.com/nyushi/launchermodoki/releases/download/v#{version}/LauncherModoki-#{version}-macOS-arm64.zip"
  name "LauncherModoki"
  desc "Keyboard-driven app launcher with a cached application list"
  homepage "https://github.com/nyushi/launchermodoki"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "LauncherModoki.app"

  caveats <<~EOS
    This build is ad-hoc signed and not notarized. macOS may block first launch.
    Free Command-Space in Spotlight or other apps before using this shortcut.
  EOS
end
