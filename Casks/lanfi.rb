cask "lanfi" do
  version "1.6.0"
  sha256 "065174af946ef3fb659e87d0858ebe86c075fd14310037c6bccfef6abf579a17"

  url "https://github.com/zheltukheen/wifa/releases/download/v#{version}/LanFi-#{version}.dmg"
  name "LanFi"
  desc "Native Wi-Fi analyzer with quality, channel and security diagnostics"
  homepage "https://github.com/zheltukheen/lanfi"

  disable! date: "2026-12-23", because: "this tap is retired; run brew tap zheltukheen/lanfi https://github.com/zheltukheen/lanfi and brew install --cask lanfi"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "LanFi.app"

  zap trash: [
    "~/Library/Application Support/LanFi",
    "~/Library/Preferences/ru.zheltukheen.LanFi.plist",
    "~/Library/Caches/ru.zheltukheen.LanFi",
  ]
end
