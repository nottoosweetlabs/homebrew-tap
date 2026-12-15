cask "ottermac" do
  version "1.4.16"
  sha256 "4c46984eb0b88faf7200671c139fab81e24641024985bfa63aaefd9d31876c88"

  url "https://ottermac.com/releases/OtterMac-#{version}.dmg"
  name "OtterMac"
  desc "Essential Mac utilities in one lightweight native app"
  homepage "https://ottermac.com/"

  livecheck do
    url "https://ottermac.com/releases/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "OtterMac.app"

  zap trash: [
    "~/Library/Application Support/OtterMac",
    "~/Library/Application Support/OtterSwitch",
    "~/Library/Caches/com.ottermac.app",
    "~/Library/Preferences/com.ottermac.app.plist",
  ]
end
