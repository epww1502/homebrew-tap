cask "virtual-display" do
  version "1.1.0"
  sha256 "9f1ffc66ec4e6553bbfcba96c5cfa7c5f9901160cc6302fd5c4009b437d6f5d7"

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
