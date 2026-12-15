cask "back2vibing" do
  version "0.0.54"
  sha256 "19b3cdd912b4ff8fc65d19aadbb209bdead34aa25162307ae05b006af76e0167"

  url "https://github.com/builtby-win/back2vibing/releases/download/native-v#{version}/back2vibing-#{version}.dmg"
  name "back2vibing"
  desc "Keeps you focused while long-running AI coding tasks finish"
  homepage "https://back2vibing.builtby.win/"

  livecheck do
    url "https://api.github.com/repos/builtby-win/back2vibing/releases?per_page=30"
    strategy :json do |json|
      json.filter_map do |release|
        next if release["draft"] || release["prerelease"]

        release["tag_name"][/\Anative-v(\d+(?:\.\d+)*)\z/, 1]
      end
    end
  end

  auto_updates true
  conflicts_with cask: "back2vibing-nightly"
  depends_on macos: :sonoma

  app "back2vibing.app"

  zap trash: [
    "~/Library/Application Support/back2vibing",
    "~/Library/Caches/back2vibing",
    "~/Library/Preferences/com.back2vibing.native.plist",
    "~/Library/Saved Application State/com.back2vibing.native.savedState",
  ]
end
