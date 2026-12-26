# typed: false
# frozen_string_literal: true

cask "wisecoco-bar" do
  version "0.1.0"
  sha256 "c1e8151378d5ce29b39d66e97975e69aff1d45759f3fb4ffc45230a3e28a419f"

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
