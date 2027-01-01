cask "keyremappermodoki" do
  version "1.0.2"
  sha256 "8f8327869b3d27864eb9f3fd2a933490c8911514089f3c68d31fcf910c80e81c"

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
