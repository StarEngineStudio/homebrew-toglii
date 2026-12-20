class TogliiCli < Formula
  desc "Command-line tunnel client for Toglii"
  homepage "https://toglii.com/"

  # A template: release CI fills in the version and sha256 on every v* tag and
  # pushes the result to the tap (StarEngineStudio/homebrew-toglii). See
  # README.md.
  #
  # Each release has its own URL whose contents never change, so the checksum
  # holds, and the version changing is what makes `brew upgrade` pick up a new
  # release. The version-less dl.toglii.com URL can't do either: a formula has
  # no `version :latest`, so Homebrew read "64" out of "aarch64" and never saw
  # an update.
  url "https://dl.toglii.com/v0.1.41/Toglii-CLI-macOS-aarch64.tar.gz"
  version "0.1.41"
  sha256 "67dcc3b0af749bdf3888f95d8967841496e15816e5d8a2042fda7947b2521eba"
  # Installs from the version-less era are recorded as version "64", which
  # sorts above every real version. A higher version_scheme marks them
  # outdated anyway, so a plain `brew upgrade` moves them over. Never lower it.
  version_scheme 1

  # CI only builds an Apple Silicon (aarch64) binary today, matching the
  # cask's arm64-only dmg. Intel Macs are not supported yet.
  depends_on arch: :arm64

  def install
    bin.install "toglii"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toglii --version")
  end
end
