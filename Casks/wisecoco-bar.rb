# typed: false
# frozen_string_literal: true

cask "wisecoco-bar" do
  version "0.2.1"
  sha256 "86b258d321302f2435e5e99f6212d49f2668235148e7f70654680dde1185c380"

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
