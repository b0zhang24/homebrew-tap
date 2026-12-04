cask "focalwisp" do
  version "0.1.7"
  sha256 "dbbd88510200f849eb11901351f2dae3cd3c50d08b88435b9b224969fbb1fb3d"

  url "https://github.com/b0zhang24/focalwisp/releases/download/#{version}/FocalWisp-#{version}-universal.dmg"
  name "FocalWisp"
  desc "Native macOS floating orb and session hub for local AI coding agents"
  homepage "https://github.com/b0zhang24/focalwisp"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "FocalWisp.app"

  zap trash: [
    "~/Library/Application Support/FocalWisp",
    "~/Library/Preferences/io.github.b0zhang24.focalwisp.plist",
  ]

  caveats <<~EOS
    FocalWisp requires local Python 3.9+ with sqlite3 (e.g. `brew install python` or Xcode Command Line Tools).

    This release is ad hoc signed and not notarized by Apple. If macOS blocks opening it, see:
      https://support.apple.com/102445

    Before permanently uninstalling, remove connected CLI hooks from Manage Connections or run:
      /bin/sh /Applications/FocalWisp.app/Contents/Resources/focalwisp disconnect all
    (Upgrading with `brew upgrade --cask focalwisp` does not require removing hooks.)
  EOS
end
