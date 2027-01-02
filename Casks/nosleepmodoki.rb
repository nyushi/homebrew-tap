cask "nosleepmodoki" do
  version "0.1.5"
  sha256 "52c9930c07df051dbb849fe752e8e0cb6ce893365404029490546929168abf81"

  url "https://github.com/nyushi/nosleepmodoki/releases/download/v#{version}/nosleepmodoki-#{version}-macOS-arm64.zip"
  name "NoSleepModoki"
  desc "Menu bar utility to prevent idle sleep on demand"
  homepage "https://github.com/nyushi/nosleepmodoki"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "NoSleepModoki.app"

  caveats <<~EOS
    This build uses Apple Development signing and is not notarized. macOS may block first launch.
    By default, the app keeps the display awake and suppresses automatic screen savers.
    Automatic locking may be delayed. Lock manually with Control-Command-Q.
    Use Turn Off to stop the current session, or uncheck Enable on Launch for future launches.
    It does not override lid closure, thermal or battery safeguards, or manual sleep.
  EOS
end
