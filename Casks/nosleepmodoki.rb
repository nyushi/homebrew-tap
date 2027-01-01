cask "nosleepmodoki" do
  version "0.1.0"
  sha256 "6c1d76514f13aaf963e4d552a7d4d84bc224ef59855e5a00c446d9d17d9e2239"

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
