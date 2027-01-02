cask "nosleepmodoki" do
  version "0.1.4"
  sha256 "d9dfb7226c2888b8e6b963a37cf6a739f03c72e28d30a79a17b5937cfe7049e1"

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
