cask "tvscope" do
  version "0.5.0"
  sha256 "80b6383ce0af329c257c6213e18c3e0a33a47ce850edafedc1ad4831569a0552"

  url "https://github.com/mehedee/TVScope/releases/download/v#{version}/TVScope-#{version}.dmg"
  name "TVScope"
  desc "Debugs, monitors and controls Android TVs over ADB"
  homepage "https://github.com/mehedee/TVScope"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "TVScope.app"
end
