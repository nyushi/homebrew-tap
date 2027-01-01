cask "keyremappermodoki" do
  version "1.0.3"
  sha256 "cdf6b2381ed01783559e50adc19b93be9f070bd280fb358e4119c012301c2c23"

  url "https://github.com/nyushi/keyremappermodoki/releases/download/v#{version}/KeyRemapperModoki-#{version}-macOS-arm64.zip"
  name "KeyRemapperModoki"
  desc "Use Space as Shift and tap Command to switch Japanese input modes"
  homepage "https://github.com/nyushi/keyremappermodoki"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "KeyRemapperModoki.app"

  caveats <<~EOS
    This build uses Apple Development signing and is not notarized. macOS may block first launch.
    Disable overlapping Karabiner-Elements rules before starting KeyRemapperModoki.
    Follow the in-app Accessibility permission guide if access is missing.
    The guide detects permission changes automatically.
  EOS
end
