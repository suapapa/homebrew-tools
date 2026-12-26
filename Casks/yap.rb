# typed: false
# frozen_string_literal: true

cask "yap" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.2"
  sha256 arm:   "15e2536227ca54ceaed2a844940180aebab91ca84b2eccbf4afeca6222b33793",
         intel: "d4fc801f3c6d3c82d306544488b0a1379989db8e8a09ab874dec5c5999f670d4"

  url "https://github.com/suapapa/yap/releases/download/v#{version}/Yap-#{version}-#{arch}.dmg"
  name "YAP"
  desc "Local-first voice-to-text desktop app for macOS"
  homepage "https://github.com/suapapa/yap"

  depends_on macos: :ventura

  app "Yap.app"

  zap trash: [
    "~/Library/Application Support/dev.homin.yap",
    "~/Library/Caches/dev.homin.yap",
    "~/Library/Logs/dev.homin.yap",
    "~/Library/Preferences/dev.homin.yap.plist",
  ]
end
