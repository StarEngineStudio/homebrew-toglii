cask "toglii" do
  version :latest
  sha256 :no_check

  url "https://dl.toglii.com/Toglii-macOS-aarch64.dmg"
  name "Toglii"
  desc "Desktop client for the Toglii game tunnel"
  homepage "https://toglii.com"

  # CI only builds an Apple Silicon (aarch64) DMG today. Intel Macs are not
  # supported yet; drop this line once a universal/x86_64 build is published.
  depends_on arch: :arm64

  app "Toglii.app"

  # The app is not yet signed/notarized with an Apple Developer ID, so macOS
  # quarantines the download and Gatekeeper reports it as "damaged". Strip the
  # quarantine attribute on install so it launches. Once the app is notarized,
  # delete this block — Gatekeeper will accept it on its own.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Toglii.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.koko.ggwp",
    "~/Library/Caches/com.koko.ggwp",
    "~/Library/Preferences/com.koko.ggwp.plist",
    "~/Library/Saved Application State/com.koko.ggwp.savedState",
    "~/Library/WebKit/com.koko.ggwp",
  ]
end
