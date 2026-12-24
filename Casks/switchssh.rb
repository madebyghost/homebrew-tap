cask "switchssh" do
  version "0.3.0"
  sha256 "7f17ffac222e0b986d4833d591be0507bc53157a2cf2d8e8a452fd3a64c25458"

  url "https://github.com/mehedee/SwitchSSH/releases/download/v#{version}/SwitchSSH-#{version}-arm64-signed.dmg"
  name "SwitchSSH"
  desc "Switches SSH keys and Git identities per repository"
  homepage "https://github.com/mehedee/SwitchSSH"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "SwitchSSH.app"
end
