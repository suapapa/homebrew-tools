# typed: false
# frozen_string_literal: true

cask "yap" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:   "def88c045101c464add3c48a92e3b6718eb6aa8acdc9efb9d7b9bbefe547b3e6",
         intel: "6a46b8cd5b3d991da82c16061f40d114a2384e9cb694b82ad8d6891cacd6faff"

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
