cask "translatekit" do
  version "2.0.0"
  sha256 "24be685586368ec5fe3fb7e31b7d4fc40035bcdda7fc7f31bf7a74f7128cf3b3"

  url "https://github.com/lglot/translate-kit/releases/download/v#{version}/TranslateKit-#{version}.zip"
  name "TranslateKit"
  desc "Instant translation in any app: hotkey replaces text in place, in both directions"
  homepage "https://github.com/lglot/translate-kit"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"

  app "TranslateKit.app"

  zap trash: [
    "~/Library/Caches/com.translatekit.app",
    "~/Library/Preferences/com.translatekit.app.plist",
  ]

  caveats <<~EOS
    Releases are not notarized yet: install with --no-quarantine,
    or right-click the app and choose Open on first launch.

    TranslateKit needs the Accessibility permission for the hotkeys
    (System Settings > Privacy & Security > Accessibility).

    The macOS Services appear after logging out and back in, or run:
      /System/Library/CoreServices/pbs -flush
  EOS
end
