cask "launchermodoki" do
  version "0.1.0"
  sha256 "fe37ceed1cface71c93235f3402f52b1636050725d2333386161bb34bee295f1"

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
