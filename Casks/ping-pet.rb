cask "ping-pet" do
  version "0.1.0"
  sha256 "14aaa534365018835ae08db36254e5b618060f4e5fe382d3991ac28fdbd76ed1"

  url "https://github.com/r0wh4n/homebrew-ping/releases/download/v#{version}/PingPet-#{version}-arm64.dmg"
  name "Ping Pet"
  desc "Desktop companion that reacts to your Ping room (theping.chat)"
  homepage "https://theping.chat"

  depends_on arch:  :arm64
  depends_on macos: ">= :big_sur"

  app "Ping Pet.app"

  zap trash: [
    "~/.ping/state.json",
    "~/Library/Application Support/chat.theping.pet",
    "~/Library/Caches/chat.theping.pet",
    "~/Library/WebKit/chat.theping.pet",
  ]
end
