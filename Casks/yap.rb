# typed: false
# frozen_string_literal: true

cask "yap" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.0"
  sha256 arm:   "fefceb4570a08509e9c85f22115fcae6b21f21ece6376202d2e8c0ef397116b4",
         intel: "eb19dec620649b70d794cafd02acb074ff35222fde605aeef8f2a51381192604"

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
