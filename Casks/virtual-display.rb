cask "virtual-display" do
  version "1.0.18"
  sha256 "d9fd5191cd8a9bf9be790ef9ea4f183b204dcb4e9842348e95e927906d71144c"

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
  depends_on macos: ">= :ventura"

  app "VirtualDisplay.app"

  zap trash: [
    "~/Library/Logs/VirtualDisplay-update.log",
    "~/Library/Logs/VirtualDisplay.log",
    "~/Library/Preferences/io.github.epww1502.virtualdisplay.plist",
  ]
end
