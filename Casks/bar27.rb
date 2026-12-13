# frozen_string_literal: true

cask "bar27" do
  version "0.4.0"
  sha256 "f5dd866bf70a0635760c7a9995028c007f5133942efe048d00ee18cf94552244"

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
