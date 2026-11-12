cask "simparcel" do
  version "1.0.4"
  sha256 "afa4711354f2c31466da33457d76fc45486a89aecdf6e4793eff942cc9c00415"

  url "https://github.com/vadimkatenin/SimParcel/releases/download/v#{version}/SimParcel-#{version}.zip"
  name "SimParcel"
  desc "Drag and drop media, apps and push payloads into iOS Simulators"
  homepage "https://github.com/vadimkatenin/SimParcel"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "SimParcel.app"

  zap trash: [
    "~/Library/Caches/com.vadimkatenin.SimParcel",
    "~/Library/HTTPStorages/com.vadimkatenin.SimParcel",
    "~/Library/Preferences/com.vadimkatenin.SimParcel.plist",
  ]
end
