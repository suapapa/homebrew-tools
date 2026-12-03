# typed: false
# frozen_string_literal: true

cask "yap" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.3"
  sha256 arm:   "13b26625d9d69e24ef23eb0d6ecb04e34a44544beb321c917e7a7cb905a04829",
         intel: "bed6e2d9bf205dd0ba301eee6a2f8cd1bf855d2707968d8a6fbba1bf22170388"

  url "https://github.com/suapapa/yap/releases/download/v#{version}/Yap-#{version}-#{arch}.dmg"
  name "YAP"
  desc "Local-first voice-to-text desktop app for macOS"
  homepage "https://github.com/suapapa/yap"

  depends_on macos: :ventura

  app "Yap.app"

  zap trash: [
    "~/Library/Application Support/io.yap.yap",
    "~/Library/Caches/io.yap.yap",
    "~/Library/Logs/io.yap.yap",
    "~/Library/Preferences/io.yap.desktop.plist",
  ]
end
