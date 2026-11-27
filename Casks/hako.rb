cask "hako" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm: "91fe7c24c3fd34dda0f63d19be1b1b99b63d2f16cb58dbf909e1b95816020c13",
         intel: "2c7b5aae7c6a4bd5194b5f8347ac8e4eab01bd7f74cf1fa34ce67910863e95f3"

  url "https://github.com/Panharoth06/hako/releases/download/v#{version}/Hako_#{version}_#{arch}.dmg",
      verified: "github.com/Panharoth06/hako/"
  name "Hako"
  desc "Local-first desktop app for managing Docker on remote Linux servers"
  homepage "https://github.com/Panharoth06/hako"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Hako.app"

  zap trash: [
    "~/Library/Application Support/io.hako.desktop",
    "~/Library/Caches/io.hako.desktop",
    "~/Library/Preferences/io.hako.desktop.plist",
    "~/Library/Saved Application State/io.hako.desktop.savedState",
  ]

  caveats <<~EOS
    If macOS Gatekeeper blocks Hako because binaries are not yet Apple-notarized, run:
      xattr -dr com.apple.quarantine /Applications/Hako.app
    Or reinstall with:
      brew install --cask --no-quarantine panharoth06/tap/hako
  EOS
end
