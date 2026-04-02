cask "translatekit" do
  version "1.0.0"
  sha256 "05ac7595381e111ac5d85997a2c3d6512ac138ed6f2e823d9904773a04081103"

  url "https://github.com/lglot/TranslateKit/releases/download/v#{version}/TranslateKit.zip"
  name "TranslateKit"
  desc "macOS menu bar app that adds Translate to your right-click context menu"
  homepage "https://github.com/lglot/TranslateKit"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "TranslateKit.app"

  zap trash: [
    "~/Library/Preferences/com.translatekit.app.plist",
    "~/Library/Caches/com.translatekit.app",
  ]

  caveats <<~EOS
    TranslateKit registers as a macOS Service.
    After installation, log out and back in (or run:
      /System/Library/CoreServices/pbs -flush
    ) to see "Translate with TranslateKit" in the Services menu.
  EOS
end
