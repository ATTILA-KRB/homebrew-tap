# frozen_string_literal: true

cask "bar27" do
  version "0.5.1"
  sha256 "248f1e95cf38ee1dec242660e019e5a5123dc8887db14a1f088601392ee484e0"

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
