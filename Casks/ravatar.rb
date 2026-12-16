# typed: false
# frozen_string_literal: true

cask "ravatar" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.0"
  sha256 arm:   "8720a80b76b14c39ef2603821b9f64d58414d6420bb41dbccb175cd6f0b1114d",
         intel: "64baf17c1d08a03aefc76c1ba1fde2a9649cba459a2237232de9e8c876e46415"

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
