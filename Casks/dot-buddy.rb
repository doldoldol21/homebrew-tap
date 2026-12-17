cask "dot-buddy" do
  version "0.3.59"
  sha256 "8fbdcbfb84331045dc5516a04b374cd6f5b89dc4a507be8bdca8e83de0fdb4e2"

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
