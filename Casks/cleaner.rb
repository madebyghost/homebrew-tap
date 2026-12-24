cask "cleaner" do
  version "2.1.0"
  sha256 "23f2af74c3628820b714358b7ab90c49856aaa0e91c3ab085a9a8287fab8f196"

  url "https://github.com/mehedee/Cleaner/releases/download/v#{version}/Cleaner-#{version}.dmg"
  name "Cleaner"
  desc "Shows your disk as a map and clears files apps can make again"
  homepage "https://github.com/mehedee/Cleaner"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Cleaner.app"
end
