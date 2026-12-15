cask "ottermac" do
  version "1.4.17"
  sha256 "67ce0f97bd18628f753c24353784a55d65f7d35e3fbc54abde48435788f9ee0e"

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
