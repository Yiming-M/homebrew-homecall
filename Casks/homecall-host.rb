# HomeCall Host: the free Mac app that runs the HomeCall server on a Mac at home.
# Tap repository Yiming-M/homebrew-homecall: brew install --cask yiming-m/homecall/homecall-host
# After host-app/scripts/release.sh, set `version` and `sha256` to what it prints (see ../README.md).
cask "homecall-host" do
  version "1.0.0"
  sha256 "ec99b769d95d524f6d6ac7dbceb38fe3509bafa5bf86effefa2e38933ed2ae80"

  url "https://github.com/Yiming-M/homecall/releases/download/v#{version}/HomeCall-Host-#{version}.dmg"
  name "HomeCall Host"
  desc "Server for private family video calls and intercom over Tailscale"
  homepage "https://yiming-m.github.io/apps/homecall/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "HomeCall Host.app"

  # Quitting stops the server; data stays in Application Support until `brew uninstall --zap`.
  uninstall quit: "io.github.yiming-m.homecall.host"

  zap trash: [
    "~/Library/Application Support/HomeCall Host",
    "~/Library/Caches/io.github.yiming-m.homecall.host",
    "~/Library/HTTPStorages/io.github.yiming-m.homecall.host",
    "~/Library/Logs/HomeCall Host",
    "~/Library/Preferences/io.github.yiming-m.homecall.host.plist",
    "~/Library/WebKit/io.github.yiming-m.homecall.host",
  ]

  caveats <<~EOS
    HomeCall requires Tailscale on this Mac and on every device that calls it:
      https://tailscale.com/download

    Open HomeCall Host from Applications to start the server and pair your devices.
  EOS
end
