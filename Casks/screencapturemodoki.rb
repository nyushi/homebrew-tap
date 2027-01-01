cask "screencapturemodoki" do
  version "0.2.1"
  sha256 "8f0586468da8ed0227ddf32d04abeade948e12ba94946784fad6898a12e9bbfc"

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
    Scrolling capture also needs Accessibility permission.
  EOS
end
