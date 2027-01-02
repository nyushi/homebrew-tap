cask "keyremappermodoki" do
  version "1.0.7"
  sha256 "9f1722d7837dc856d33c43e9bf3b4e08c8eacef5078676174d5c48740ef53828"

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
