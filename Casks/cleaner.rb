cask "cleaner" do
  version "2.0.0"
  sha256 "b1a8de13d6c813643b35223fb1a8159f12f550310a35a144d26e6a534ef9e42c"

  url "https://github.com/mehedee/Cleaner/releases/download/v#{version}/Cleaner-#{version}.dmg"
  name "Cleaner"
  desc "Shows your disk as a map and clears files apps can make again"
  homepage "https://github.com/mehedee/Cleaner"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Cleaner.app"
end
