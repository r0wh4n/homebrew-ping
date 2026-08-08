cask "ping-pet" do
  version "0.1.0"
  sha256 "b2c34683aa0c5682f6a5d256cf78af09fcdb4b292f8ed595dd134d4cc9c4ff78"

  url "https://github.com/r0wh4n/homebrew-ping/releases/download/v#{version}/PingPet-#{version}-universal.dmg"
  name "Ping Pet"
  desc "Desktop companion that reacts to your Ping room (theping.chat)"
  homepage "https://theping.chat"

  app "Ping Pet.app"

  zap trash: [
    "~/.ping/state.json",
    "~/Library/Application Support/chat.theping.pet",
    "~/Library/Caches/chat.theping.pet",
    "~/Library/WebKit/chat.theping.pet",
  ]

  caveats <<~EOS
    Ping Pet is ad-hoc signed (not yet notarized), so install it with --no-quarantine:
      brew install --cask --no-quarantine ping-pet

    If macOS already blocked it, re-run:
      brew reinstall --cask --no-quarantine ping-pet
  EOS
end
