cask "ping-pet" do
  version "0.1.0"
  sha256 "3d124ba627ae31ef0efa69fbea3a2e57a28122b5e044ae82333b77eaf0bcb523"

  url "https://github.com/r0wh4n/homebrew-ping/releases/download/v#{version}/PingPet-#{version}-arm64.dmg"
  name "Ping Pet"
  desc "Desktop companion that reacts to your Ping room (theping.chat)"
  homepage "https://theping.chat"

  depends_on arch: :arm64

  app "Ping Pet.app"

  zap trash: [
    "~/.ping/state.json",
    "~/Library/Application Support/chat.theping.pet",
    "~/Library/Caches/chat.theping.pet",
    "~/Library/WebKit/chat.theping.pet",
  ]
end
