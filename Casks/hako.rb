cask "hako" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "1df2c11751751397866f1314bdb3f33625a966963ae80b7c7fc42db2a3b6c30a",
         intel: "bac6cc840fdcfdeb91294ba4a5cab78aa1aaa569a7d4e95675d1aac65ccb1f5a"

  url "https://github.com/Panharoth06/hako/releases/download/v#{version}/Hako_#{version}_#{arch}.dmg"
  name "Hako"
  desc "Local-first desktop app for managing Docker on remote Linux servers"
  homepage "https://github.com/Panharoth06/hako"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Hako.app"

  zap trash: [
    "~/Library/Application Support/io.hako.desktop",
    "~/Library/Caches/io.hako.desktop",
    "~/Library/Preferences/io.hako.desktop.plist",
    "~/Library/Saved Application State/io.hako.desktop.savedState",
  ]

  caveats <<~EOS
    Hako is not yet Apple-notarized. On first launch, macOS may report
    "Hako is damaged and can't be opened". Run:

      xattr -dr com.apple.quarantine /Applications/Hako.app

    Homebrew re-applies quarantine after each upgrade, so repeat this after
    `brew upgrade --cask hako` until notarized builds ship.
  EOS
end
