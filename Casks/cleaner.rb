cask "cleaner" do
  version "2.2.0"
  sha256 "3e8a27d82f2ec6c9c8b33c08b757acb3f8517ea2df332f694047e6fcebf22cc2"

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
