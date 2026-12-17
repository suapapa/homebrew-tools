# typed: false
# frozen_string_literal: true

cask "ravatar" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.2"
  sha256 arm:   "37f8d127638a697ba473e68a6456526487c84f2ae0f4d71feaf645c4ced46697",
         intel: "e298a494f675b10ff7d703c19a9ea68bf2bf2f864d35557586de5be76699b6da"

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
