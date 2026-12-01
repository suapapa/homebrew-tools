# typed: false
# frozen_string_literal: true

cask "yap" do
  version "0.1.0"
  sha256 "3c9dbc1ba478e06d5fd812e1aaddca89c3c0fef692e4a63011266f3239b7f332"

  url "https://github.com/suapapa/yap/releases/download/v#{version}/Yap-#{version}-arm64.dmg"
  name "YAP"
  desc "Local-first voice-to-text desktop app for macOS"
  homepage "https://github.com/suapapa/yap"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "Yap.app"

  zap trash: [
    "~/Library/Application Support/io.yap.yap",
    "~/Library/Caches/io.yap.yap",
    "~/Library/Logs/io.yap.yap",
    "~/Library/Preferences/io.yap.desktop.plist",
  ]
end
