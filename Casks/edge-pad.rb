cask "edge-pad" do
  version "1.2.3"
  sha256 "1879b5e76188acc96715e01731522f08fee81f80a9b0f9fc42be6a206bc89d7f"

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
