cask "virtual-display" do
  version "1.1.1"
  sha256 "fa2d479f88eb01eb50ddbc1aa20370e3507b1ca6664136b18dd2fa214c0388b2"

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
