# typed: false
# frozen_string_literal: true

cask "ravatar" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.3"
  sha256 arm:   "bba00cb2a228bf1afeee3b04c3b1c0e3762077d2095418bd9187d09242098fac",
         intel: "5ede0a5d2c9c982e6f21cf4759bb6fac7129044c3d4d7dddaf9e6cee32cbbb85"

  url "https://github.com/suapapa/ravatar/releases/download/v#{version}/Ravatar-#{version}-#{arch}.dmg"
  name "Ravatar"
  desc "Live2D-style transparent desktop avatar overlay for macOS"
  homepage "https://github.com/suapapa/ravatar"

  depends_on macos: :ventura

  app "Ravatar.app"
  binary "#{appdir}/Ravatar.app/Contents/MacOS/ravatar"

  zap trash: [
    "~/Library/Application Support/dev.homin.ravatar",
    "~/Library/Caches/dev.homin.ravatar",
    "~/Library/Preferences/dev.homin.ravatar.plist",
  ]
end
