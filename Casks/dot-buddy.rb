cask "dot-buddy" do
  version "0.3.60"
  sha256 "fbba5b37bc6f4046a95a8b42716f8778b4da704f60caa5033ea2f554e617f5f2"

  url "https://github.com/dot-buddy/dot-buddy/releases/download/v#{version}/Dot-Buddy-#{version}.zip"
  name "Dot Buddy"
  desc "Pixel desktop pet"
  homepage "https://github.com/dot-buddy/dot-buddy"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Dot Buddy.app"

  zap trash: [
    "~/Library/Application Support/DotBuddy",
    "~/Library/Preferences/io.github.doldoldol21.dot-buddy.plist",
  ]

  caveats <<~EOS
    Dot Buddy is signed but not notarized, so macOS blocks the first launch.
    Open it once, then choose "Open Anyway" in System Settings > Privacy & Security.
  EOS
end
