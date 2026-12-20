# Rein's Homebrew cask, as published in the stevenzaluk/homebrew-tap repo.
# scripts/release.sh fills in the version and checksum and pushes it there;
# change it here, not in the tap.
cask "rein" do
  version "0.37.0"
  sha256 "711e09405c0097c4ebc3540cc67b8e2452e17839f476fe23be7218604dc1d2d3"

  url "https://github.com/stevenzaluk/homebrew-tap/releases/download/rein-v#{version}/Rein-#{version}-arm64.zip"
  name "Rein"
  desc "Nord-themed app for Claude Code, a shell and a file tree"
  homepage "https://github.com/stevenzaluk/homebrew-tap"

  # Rein updates itself (src/main/self-update.ts), so a plain `brew upgrade`
  # leaves it alone; `brew upgrade --cask rein` still works.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Rein.app"
  binary "#{appdir}/Rein.app/Contents/Resources/rein"

  # Rein is signed with its own certificate, not an Apple Developer ID, so
  # macOS would refuse to open it the first time. Installing it from this tap is the
  # consent to run it, so the quarantine flag the download got is cleared.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Rein.app"]
  end

  # com.szaluk.rein was 0.1.0's identifier.
  zap trash: [
    "~/.config/rein",
    "~/Library/Application Support/Rein",
    "~/Library/Preferences/com.stevenzaluk.rein.plist",
    "~/Library/Preferences/com.szaluk.rein.plist",
    "~/Library/Saved Application State/com.stevenzaluk.rein.savedState",
    "~/Library/Saved Application State/com.szaluk.rein.savedState",
  ]
end
