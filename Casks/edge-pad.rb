cask "edge-pad" do
  version "1.2.1"
  sha256 "48b722de1dd3202ad48936529a1059c504052cbb03f916214d5018b2ebf37f89"

  url "https://github.com/dadada98hu/edge-pad/releases/download/v#{version}/EdgePad-v#{version}-macOS.zip"
  name "EdgePad"
  desc "Transparent, zero-dependency macOS trackpad edge-gesture & light-utility menu bar app"
  homepage "https://github.com/dadada98hu/edge-pad"

  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "EdgePad.app"

  caveats <<~EOS
    EdgePad open-source builds are ad-hoc signed (not notarized with a personal Apple ID).
    If macOS Gatekeeper blocks first launch, run once:
      xattr -dr com.apple.quarantine /Applications/EdgePad.app

    Then grant Accessibility permission in:
      System Settings -> Privacy & Security -> Accessibility
  EOS

  zap trash: [
    "~/Library/Preferences/io.github.dadada98hu.edgepad.plist",
  ]
end
