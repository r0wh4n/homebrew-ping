cask "ping-pet" do
  version "0.2.0"
  sha256 "4525406f65373c1115520cea4f9b52d7dffa4a67461a3f70096cd34698418afd"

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
