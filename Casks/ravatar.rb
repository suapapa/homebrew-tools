# typed: false
# frozen_string_literal: true

cask "ravatar" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.3"
  sha256 arm:   "f4903bddf8f352e4c7e167ccdae8a964bad411cc3344863ba83e3f3e42b6fd64",
         intel: "d75f75acede834d8f75ab927250e737e9a83cbac297c52b33f65452fedb4c470"

  url "https://github.com/suapapa/ravatar/releases/download/v#{version}/Ravatar-#{version}-#{arch}.dmg"
  name "Ravatar"
  desc "Live2D-style transparent desktop avatar overlay for macOS"
  homepage "https://github.com/suapapa/ravatar"

  depends_on macos: :ventura

  app "Ravatar.app"
  binary "#{appdir}/Ravatar.app/Contents/MacOS/ravatar"

  zap trash: [
    "~/Library/Application Support/io.ravatar.ravatar",
    "~/Library/Caches/io.ravatar.ravatar",
    "~/Library/Preferences/io.ravatar.ravatar.plist",
  ]
end
