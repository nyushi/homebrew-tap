cask "keyremappermodoki" do
  version "1.0.0"
  sha256 "28c672f261c1e5898c7646b11edd954c0cf2cb4f644ffc153ada8defc5c43bdd"

  url "https://github.com/nyushi/keyremappermodoki/releases/download/v#{version}/KeyRemapperModoki-#{version}-macOS-arm64.zip"
  name "KeyRemapperModoki"
  desc "Use Space as Shift and tap Command to switch Japanese input modes"
  homepage "https://github.com/nyushi/keyremappermodoki"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "KeyRemapperModoki.app"

  caveats <<~EOS
    This build is not notarized. macOS may block first launch.
    Disable overlapping Karabiner-Elements rules before starting KeyRemapperModoki.
    Allow KeyRemapperModoki in System Settings > Privacy & Security > Accessibility.
  EOS
end
