cask "ottermac" do
  version "1.4.6"
  sha256 "9a7dac8926d4eff5924dff71ee501cade43c5aa4832855471aff402ad821c831"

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
    "~/Library/Caches/com.hypertrophy.otterswitch",
    "~/Library/Preferences/com.hypertrophy.otterswitch.plist",
  ]
end
