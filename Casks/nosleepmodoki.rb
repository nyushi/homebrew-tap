cask "nosleepmodoki" do
  version "0.1.2"
  sha256 "979c1f832507b9ac123a2fc683acf3e26392247c3151d35a0eee654419cb7f55"

  url "https://github.com/nyushi/nosleepmodoki/releases/download/v#{version}/nosleepmodoki-#{version}-macOS-arm64.zip"
  name "NoSleepModoki"
  desc "Menu bar utility to prevent idle sleep on demand"
  homepage "https://github.com/nyushi/nosleepmodoki"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "NoSleepModoki.app"

  caveats <<~EOS
    This build uses Apple Development signing and is not notarized. macOS may block first launch.
    Idle sleep prevention is off at startup. Enable it explicitly in the menu bar.
    It does not override lid closure, thermal or battery safeguards, or manual sleep.
  EOS
end
