# typed: false
# frozen_string_literal: true

cask "ravatar" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.2"
  sha256 arm:   "8f0538fedd7be0513be90ab4f27e795054b9d1bc57636d6b85d17c83f8002605",
         intel: "1193f5ad4d58f3ff86cc110fd6e0ecae430b116c595eddede989fb27598a2d5d"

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
