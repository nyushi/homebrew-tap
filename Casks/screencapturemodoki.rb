cask "screencapturemodoki" do
  version "0.2.3"
  sha256 "b8c01aaea2b51077f20478f0e2bbda34582109c0b2f9331e2ba8319751f8d7d9"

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
