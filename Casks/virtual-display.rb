cask "virtual-display" do
  version "1.0.20"
  sha256 "6d01f1b5999c9370484f0c517611da17dcca1ce5764539b9841d0a2d170f9d82"

  url "https://github.com/epww1502/virtual-display-releases/releases/download/v#{version}/VirtualDisplay-#{version}.zip"
  name "Virtual Display"
  desc "Menu bar app for virtual HiDPI displays and external monitor control"
  homepage "https://github.com/epww1502/virtual-display-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  # 앱이 스스로 업데이트한다. brew upgrade 는 --greedy 일 때만 건드린다.
  auto_updates true
  depends_on macos: :ventura

  app "VirtualDisplay.app"

  zap trash: [
    "~/Library/Logs/VirtualDisplay-update.log",
    "~/Library/Logs/VirtualDisplay.log",
    "~/Library/Preferences/io.github.epww1502.virtualdisplay.plist",
  ]
end
