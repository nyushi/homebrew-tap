cask "imemodoki" do
  version "0.2.1"
  sha256 "70245417f3fedf44e69d8d81a51c7ca67147c5c4312e7df3ba9b0a843c3b8332"

  url "https://github.com/nyushi/imemodoki/releases/download/v#{version}/Imemodoki-#{version}-macOS-arm64.zip"
  name "Imemodoki"
  desc "Japanese input method with live conversion and local MCP integration"
  homepage "https://github.com/nyushi/imemodoki"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  input_method "Imemodoki.app"

  postflight do
    result = system_command "#{cask.config.input_methoddir}/Imemodoki.app/Contents/MacOS/Imemodoki",
                            args: ["--setup"], sudo: false, must_succeed: false, print_stdout: true
    opoo "Run the setup command in the caveats after allowing first launch." unless result.success?
  end

  caveats <<~EOS
    This build is ad-hoc signed and not notarized. macOS may block first launch.
    Select Imemodoki from the input menu. To retry registration and restart the IME:
      "$HOME/Library/Input Methods/Imemodoki.app/Contents/MacOS/Imemodoki" --setup
    Finish composing before upgrading. Switch input sources before uninstalling.
    The optional MCP server uses stdio and does not listen on a network port.
  EOS
end
