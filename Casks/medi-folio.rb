# typed: false
# frozen_string_literal: true

cask "medi-folio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.3"
  sha256 arm:   "4d1c8a05d1afab3ab217f1a6e307f1347bab1907ec7e84bbf44a336a2f692a27",
         intel: "eb10b62b21b2312662c3735e224b605236f0ffb9b277a3ae4eff1f8e80205f7c"

  url "https://github.com/suapapa/medi-folio/releases/download/v#{version}/MediFolio-#{version}-#{arch}.dmg"
  name "MediFolio"
  desc "Local-only macOS desktop app for organizing medical insurance claim documents"
  homepage "https://github.com/suapapa/medi-folio"

  depends_on macos: :ventura

  app "MediFolio.app"

  zap trash: [
    "~/Library/Application Support/dev.homin.medi-folio",
    "~/Library/Caches/dev.homin.medi-folio",
    "~/Library/Preferences/dev.homin.medi-folio.plist",
  ]
end
