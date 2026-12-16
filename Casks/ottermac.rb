cask "ottermac" do
  version "1.4.19"
  sha256 "517beca47e98c410df3c30829e53f9e2140be08d3a35f884137fcd82b2e505e5"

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
    "~/Library/Caches/com.ottermac.app",
    "~/Library/Preferences/com.ottermac.app.plist",
  ]
end
