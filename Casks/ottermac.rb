cask "ottermac" do
  version "1.4.1"
  sha256 "ebff9a5740c3fbb11bfcaf8ae41b076b584e9d57d1a8220299446d73385aafed"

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
