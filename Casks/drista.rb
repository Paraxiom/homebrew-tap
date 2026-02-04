cask "drista" do
  version "0.1.0"
  sha256 "fc079437fe745ff3319fbd533449b19bb28c112cfa8c89c11db114944b8a8dc4"

  url "https://drista.paraxiom.org/releases/Drista-macos-arm64.zip"
  name "Drista"
  desc "Post-quantum secure chat for Paraxiom collaborators"
  homepage "https://drista.paraxiom.org"

  depends_on macos: ">= :monterey"
  depends_on arch: :arm64

  app "Drista.app"

  zap trash: [
    "~/Library/Application Support/org.paraxiom.drista",
    "~/Library/Caches/org.paraxiom.drista",
    "~/Library/Preferences/org.paraxiom.drista.plist",
  ]
end
