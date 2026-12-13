cask "ottermac" do
  version "1.2.1"
  sha256 "cdcf1d884f288717406d17653f8273ec91cd9999b310bfada3d2ecc839aa77ba"

  url "https://ottermac.com/releases/OtterMac-#{version}.dmg"
  name "OtterMac"
  desc "14 native macOS utilities in one 15 MB Apple Silicon Swift app"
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
