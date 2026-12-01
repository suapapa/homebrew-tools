# typed: false
# frozen_string_literal: true

cask "yap" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.2"
  sha256 arm:   "7e464b4489e2fd11bdbe974224dcee7dd1f689e907d6753bd753025a576b2589",
         intel: "ab5dd477b72da0b34112f07259c4ff50a3d29e8b65b36c4e986c54aaf5dfb556"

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
