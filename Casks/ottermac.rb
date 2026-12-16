cask "ottermac" do
  version "1.4.20"
  sha256 "b8c061fb1491c6e7d0c1348702ed3e33f80c56401012b87e004ac1ac55fc04cc"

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
