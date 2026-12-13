cask "ottermac" do
  version "1.1.1"
  sha256 "637067bf3894e9625d37c1edc3de3972c6034b9c8112262b3b3481d0dbd841b3"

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
