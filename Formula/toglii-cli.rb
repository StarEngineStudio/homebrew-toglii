class TogliiCli < Formula
  desc "Command-line tunnel client for Toglii"
  homepage "https://toglii.com"

  # Stable, version-less URL — CI overwrites this file in place on every
  # release, so the formula never needs touching again (same trick the
  # toglii cask uses; see DISTRIBUTION.md).
  url "https://dl.toglii.com/Toglii-CLI-macOS-aarch64.tar.gz"
  version :latest
  sha256 :no_check

  # CI only builds an Apple Silicon (aarch64) binary today, matching the
  # cask's arm64-only dmg. Intel Macs are not supported yet.
  depends_on arch: :arm64

  def install
    bin.install "toglii"
  end

  test do
    system "#{bin}/toglii", "--version"
  end
end
