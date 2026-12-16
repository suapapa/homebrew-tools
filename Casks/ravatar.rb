# typed: false
# frozen_string_literal: true

cask "ravatar" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.1"
  sha256 arm:   "4515eae93d3fce57ae3a1114c988b987517bde52d7c20976f8e2456bd15def7e",
         intel: "03ee8e47a52ad00dc62715779013e7394c271769abc2b5458b10ef897cf8d441"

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
