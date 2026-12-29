cask "edge-pad" do
  version "1.2.4"
  sha256 "93207f9d693670969418243d46326848b32e7cab1b453ea2889d743891e1fefd"

  url "https://github.com/dadada98hu/edge-pad/releases/download/v#{version}/EdgePad-v#{version}-macOS.zip"
  name "EdgePad"
  desc "Trackpad edge-gesture and light-utility menu bar app"
  homepage "https://github.com/dadada98hu/edge-pad"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "EdgePad.app"

  zap trash: "~/Library/Preferences/io.github.dadada98hu.edgepad.plist"

  caveats <<~EOS
    EdgePad open-source builds are ad-hoc signed (not notarized with a personal Apple ID).
    If macOS Gatekeeper blocks first launch, run once:
      xattr -dr com.apple.quarantine /Applications/EdgePad.app

    Then grant Accessibility permission in:
      System Settings -> Privacy & Security -> Accessibility
  EOS
end
