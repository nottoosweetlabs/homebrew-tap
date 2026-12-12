cask "otterkit" do
  version "1.1.0"
  sha256 "003eeede08761e845d5197c5e239a5d054bbefc64c5c527a0d33e8d12a255518"

  url "https://otterkit.nottoosweetlabs.com/releases/OtterKit-#{version}.dmg"
  name "OtterKit"
  desc "14 native macOS utilities in one 15 MB Apple Silicon Swift app"
  homepage "https://otterkit.nottoosweetlabs.com/"

  livecheck do
    url "https://otterkit.nottoosweetlabs.com/releases/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "OtterKit.app"

  zap trash: [
    "~/Library/Application Support/OtterKit",
    "~/Library/Preferences/com.hypertrophy.otterswitch.plist",
  ]
end
