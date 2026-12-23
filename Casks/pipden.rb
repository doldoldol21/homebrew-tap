cask "pipden" do
  version "0.1.6"
  sha256 "b64b6366c211d27a0055f49a18dab8792a146d607e1daafe8554e27e3d4fbc69"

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
