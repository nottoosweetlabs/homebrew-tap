cask "ottermac" do
  version "1.4.22"
  sha256 "1fd5c0fa7156b8953d9889701965edf1446502410f3054fdcc4bdd2c5dc31233"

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
