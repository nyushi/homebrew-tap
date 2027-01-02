cask "nosleepmodoki" do
  version "0.1.3"
  sha256 "4c0db7d03f2770377012de94c98564cd10b810c237ebafb8ca0f9c7e446ec5a8"

  url "https://github.com/nyushi/nosleepmodoki/releases/download/v#{version}/nosleepmodoki-#{version}-macOS-arm64.zip"
  name "NoSleepModoki"
  desc "Menu bar utility to prevent idle sleep on demand"
  homepage "https://github.com/nyushi/nosleepmodoki"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "NoSleepModoki.app"

  caveats <<~EOS
    This build uses Apple Development signing and is not notarized. macOS may block first launch.
    Idle system sleep prevention is on by default at app launch; display sleep remains allowed.
    Use Turn Off to stop the current session, or uncheck Enable on Launch for future launches.
    It does not override lid closure, thermal or battery safeguards, or manual sleep.
  EOS
end
