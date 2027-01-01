# typed: false
# frozen_string_literal: true

cask "wisecoco-bar" do
  version "0.3.1"
  sha256 "5e66d9f28098cbcb68f16ea69b3b36c2fd5c46e8a03ac00ccc880d1ef3375da6"

  url "https://github.com/suapapa/wisecoco14/releases/download/v#{version}/WisecocoBar-#{version}-arm64.dmg"
  name "WisecocoBar"
  desc "Menu bar daemon and native Rust dashboard for Wisecoco 14\" touch bar monitor"
  homepage "https://github.com/suapapa/wisecoco14"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "WisecocoBar.app"
  binary "#{appdir}/WisecocoBar.app/Contents/MacOS/wisecoco-ctl"

  zap trash: [
    "~/.config/wisecoco14",
    "~/Library/Application Support/WisecocoBar",
    "~/Library/Logs/WisecocoBar",
    "~/Library/Preferences/dev.homin.wisecoco-bar.plist",
  ]
end
