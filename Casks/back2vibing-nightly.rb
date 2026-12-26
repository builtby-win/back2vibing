cask "back2vibing-nightly" do
  version "0.0.66"
  sha256 "4823c5ce33e17f0f6a0a30eb306b9c9a2870261599cadf61878f41d9fdcb5ab6"

  url "https://github.com/builtby-win/back2vibing/releases/download/native-v0.0.66/back2vibing-#{version}.dmg"
  name "back2vibing Nightly"
  desc "Nightly alpha builds for back2vibing"
  homepage "https://back2vibing.builtby.win/"

  livecheck do
    url "https://api.github.com/repos/builtby-win/back2vibing/releases?per_page=30"
    strategy :json do |json|
      json.filter_map do |release|
        next if release["draft"] || !release["prerelease"]

        release["tag_name"][/\Anative-v(\d+(?:\.\d+)*)\z/, 1]
      end
    end
  end

  auto_updates true
  conflicts_with cask: "back2vibing"
  depends_on macos: :sonoma

  app "back2vibing.app"

  zap trash: [
    "~/Library/Application Support/back2vibing",
    "~/Library/Caches/back2vibing",
    "~/Library/Preferences/com.back2vibing.native.plist",
    "~/Library/Saved Application State/com.back2vibing.native.savedState",
  ]
end
