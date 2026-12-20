# typed: false
# frozen_string_literal: true

cask "gaksi" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.1"
  sha256 arm:   "f1fc5024ab32f7933064d03e709439ae541ed1e3b464310a7215609d1cca75de",
         intel: "984e4c2f82cb7b3e551b8d378d098734d23022c07d07bd39a927c73b7a1afb83"

  url "https://github.com/suapapa/gaksi/releases/download/v#{version}/Gaksi-#{version}-#{arch}.dmg"
  name "Gaksi"
  desc "Live2D-style transparent desktop avatar overlay for macOS"
  homepage "https://github.com/suapapa/gaksi"

  depends_on macos: :ventura

  app "Gaksi.app"
  binary "#{appdir}/Gaksi.app/Contents/MacOS/gaksi"

  zap trash: [
    "~/Library/Application Support/dev.homin.gaksi",
    "~/Library/Caches/dev.homin.gaksi",
    "~/Library/Preferences/dev.homin.gaksi.plist",
  ]
end
