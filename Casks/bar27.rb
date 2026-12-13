# frozen_string_literal: true

cask "bar27" do
  version "0.5.0"
  sha256 "c03e97a1514e7bbdcb7ce5c3ca447720954891de3ea01632309dd49278b642b1"

  url "https://github.com/ATTILA-KRB/bar27/releases/download/v#{version}/Bar27-#{version}.dmg"
  name "Bar27"
  desc "Menu bar manager"
  homepage "https://github.com/ATTILA-KRB/bar27"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :golden_gate"

  app "Bar27.app"

  uninstall quit: "com.attila-krb.Bar27"

  zap trash: [
    "~/Library/Application Support/com.attila-krb.Bar27",
    "~/Library/Caches/com.attila-krb.Bar27",
    "~/Library/HTTPStorages/com.attila-krb.Bar27",
    "~/Library/Preferences/com.attila-krb.Bar27.plist",
  ]
end
