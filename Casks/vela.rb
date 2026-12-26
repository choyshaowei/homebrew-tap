cask "vela" do
  version "1.0.2"
  sha256 "3157017ec180560b7689920dd53e4a5bf49034022a8bf757186d5853cd2a68ef"

  url "https://github.com/choyshaowei/vela/releases/download/v#{version}/Vela-#{version}.zip"
  name "Vela"
  desc "System monitor for the menu bar"
  homepage "https://github.com/choyshaowei/vela"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Vela.app"

  uninstall quit: "com.shaoweichoy.vela"

  zap launchctl: "com.shaoweichoy.vela.fanhelper",
      delete:    [
        "/Library/LaunchDaemons/com.shaoweichoy.vela.fanhelper.plist",
        "/Library/PrivilegedHelperTools/com.shaoweichoy.vela.fanhelper",
      ],
      trash:     [
        "~/Library/Application Scripts/com.shaoweichoy.vela.widgets",
        "~/Library/Containers/com.shaoweichoy.vela.widgets",
        "~/Library/Preferences/com.shaoweichoy.vela.plist",
      ]

  caveats <<~EOS
    Vela isn't notarized by Apple yet, so macOS blocks it after each install or upgrade.
    To allow it, open Vela once, then go to System Settings > Privacy & Security
    and click Open Anyway.

    If you use fan control, click Update in Vela's Settings > Fans after an upgrade,
    and Remove there before you uninstall.
  EOS
end
