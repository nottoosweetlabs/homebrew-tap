cask "ottermac" do
  version "1.2.0"
  sha256 "e05354c6af95fc04ebcbb004f552445ecceb9bdc12ca2b160cd2fe1fa7d6c101"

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
    "~/Library/Application Support/OtterSwitch",
    "~/Library/Caches/com.hypertrophy.otterswitch",
    "~/Library/Preferences/com.hypertrophy.otterswitch.plist",
  ]
end
