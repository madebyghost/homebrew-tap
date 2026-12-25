cask "tvscope" do
  version "0.4.0"
  sha256 "5dc84892c4d68c24a9add8a3edea01fd98f0c26c9291a78413a5ae365e0b5ebc"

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
