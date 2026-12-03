# typed: false
# frozen_string_literal: true

cask "yap" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.2"
  sha256 arm:   "0aba640c62e6896bb3ccce5d0abeb42358c80e75a90b7403f0a3f31bf6f4cb8f",
         intel: "a53b3254b9941287a934d627d70152c9585955215128c1ea40ed7fc6c9ef68a8"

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
