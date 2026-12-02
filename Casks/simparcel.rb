cask "simparcel" do
  version "1.1.0"
  sha256 "7b1cb8236466c463007fcc34f096e2fba9a2a92a8381d441b4bb7da8408db2c9"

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
