cask "gimmefiles" do
  version "0.1.1"
  sha256 "6ffa3f75e02a01c154b7491087076632153e18c67772e7e79277236c44130d2a"

  url "https://github.com/dmitriibjsdev-cloud/gimmefiles-dist/releases/download/v#{version}/GimmeFiles-#{version}-macos-universal.dmg"
  name "Gimme Files"
  desc "Send files straight from one device to another through a link"
  homepage "https://gimmefiles.web.app/"

  depends_on macos: ">= :sonoma"

  app "Gimme Files.app"

  zap trash: [
    "~/Library/Application Support/app.gimmefiles.desktop",
    "~/Library/Caches/app.gimmefiles.desktop",
    "~/Library/Logs/app.gimmefiles.desktop",
    "~/Library/Preferences/app.gimmefiles.desktop.plist",
    "~/Library/WebKit/app.gimmefiles.desktop",
  ]
end
