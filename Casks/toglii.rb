cask "toglii" do
  # A template: release CI fills in the version and sha256 on every v* tag and
  # pushes the result to the tap (StarEngineStudio/homebrew-toglii). See
  # README.md. A real version is what makes `brew upgrade` update the app;
  # `version :latest` casks are skipped unless run with --greedy. The app's
  # own updater stands aside when it finds this cask's Caskroom folder, so
  # brew stays the only thing that updates a cask install.
  version "0.1.39"
  sha256 "4142195fa77dadbba0f6c74fac85d99ad1a391e83c85f7bd0bec1826496297a0"

  url "https://dl.toglii.com/v#{version}/Toglii-macOS-aarch64.dmg"
  name "Toglii"
  desc "Desktop client for the Toglii game tunnel"
  homepage "https://toglii.com/"

  # CI only builds an Apple Silicon (aarch64) DMG today. Intel Macs are not
  # supported yet; drop the arch line once a universal/x86_64 build is published.
  depends_on arch: :arm64
  depends_on :macos

  # The bundle is named after the Tauri `productName` in src-tauri/tauri.conf.json.
  app "Toglii.app"

  # The app is not yet signed/notarized with an Apple Developer ID, so macOS
  # quarantines the download and Gatekeeper reports it as "damaged". Strip the
  # quarantine attribute on install so it launches. Once the app is notarized,
  # delete this block — Gatekeeper will accept it on its own. Homebrew 7 takes
  # declarative `postflight_steps`; a plain `postflight` block is deprecated.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Toglii.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.koko.ggwp",
    "~/Library/Caches/com.koko.ggwp",
    "~/Library/Preferences/com.koko.ggwp.plist",
    "~/Library/Saved Application State/com.koko.ggwp.savedState",
    "~/Library/WebKit/com.koko.ggwp",
  ]
end
