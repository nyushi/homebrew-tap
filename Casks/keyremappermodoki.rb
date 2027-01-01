cask "keyremappermodoki" do
  version "1.0.1"
  sha256 "d82a56730fff29c6b8c9ba23076b1267ef70016baa3cd423191c262fa9c7a61f"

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
    Allow KeyRemapperModoki in System Settings > Privacy & Security > Accessibility.
  EOS
end
