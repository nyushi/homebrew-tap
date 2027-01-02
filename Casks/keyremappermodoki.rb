cask "keyremappermodoki" do
  version "1.0.6"
  sha256 "7deec5df1b1e9051ead0e7c99f984192d2b20b87a7364b20b33f757e350b7807"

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
