# typed: false
# frozen_string_literal: true

cask "ravatar" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.0"
  sha256 arm:   "587b82d173c5fee8ab381c38e01230ee93fb0fe47fcb91d44544b5251e578b87",
         intel: "13614284ff6219d21ce040a8ef346c8012c70cd25020ec954e37497de67da470"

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
