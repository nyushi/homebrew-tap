cask "screencapturemodoki" do
  version "0.2.4"
  sha256 "3d57a4f1a3d383939117454c390237b06c1d9156b3d84797bbbb0155bdae9c31"

  url "https://github.com/nyushi/screencapturemodoki/releases/download/v#{version}/ScreenCaptureModoki-#{version}-macOS-arm64.zip"
  name "ScreenCaptureModoki"
  desc "Menu bar screenshot tool with annotations and scrolling capture"
  homepage "https://github.com/nyushi/screencapturemodoki"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "ScreenCaptureModoki.app"

  caveats <<~EOS
    This build is signed with Apple Development and is not notarized.
    macOS may block first launch. Allow Screen Recording for screenshots.
    Scrolling capture also needs Accessibility permission; follow its in-app guide.
    Select scrolling capture again after granting access; it does not start automatically.
  EOS
end
