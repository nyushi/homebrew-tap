cask "screencapturemodoki" do
  version "0.2.6"
  sha256 "1aafafd71160922ac0c2adac8f4c66faf8bad3896180911168a9720c00ad1098"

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
