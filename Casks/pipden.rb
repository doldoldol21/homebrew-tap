cask "pipden" do
  version "0.1.2"
  sha256 "ae2a33f05213982591df6e89cad3d6927cca8b0715441e898ec76d0337cc8f07"

  url "https://github.com/dot-buddy/pipden/releases/download/v#{version}/pipden-#{version}.zip"
  name "pipden"
  desc "Terminal that keeps your tabs and shows which Claude Code session needs you"
  homepage "https://github.com/dot-buddy/pipden"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "pipden.app"

  zap trash: [
    "~/.config/pipden",
    "~/Library/Application Support/pipden",
    "~/Library/Preferences/io.github.doldoldol21.pipden.plist",
  ]

  caveats <<~EOS
    pipden is signed but not notarized, so macOS blocks the first launch.
    Open it once, then choose "Open Anyway" in System Settings > Privacy & Security.
  EOS
end
