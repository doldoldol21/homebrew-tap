cask "pipden" do
  version "0.1.5"
  sha256 "661995a70e15f27c3e26cb29742024d85dc7900490f3fef3dc7d9e51587fe80c"

  url "https://github.com/dot-buddy/pipden/releases/download/v#{version}/pipden-#{version}.zip"
  name "pipden"
  desc "Terminal that brings your tabs back and shows which one needs you"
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
