# typed: false
# frozen_string_literal: true

cask "medi-folio" do
  version "0.1.0"
  sha256 "5bb24d8b61c420f28f32e47ba36a55d0a869b79c8a726931c328ecb7387379a4"

  url "https://github.com/suapapa/medi-folio/releases/download/v#{version}/MediFolio-#{version}-arm64.dmg"
  name "MediFolio"
  desc "Local-only macOS desktop app for organizing medical insurance claim documents"
  homepage "https://github.com/suapapa/medi-folio"

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "MediFolio.app"

  zap trash: [
    "~/Library/Application Support/dev.homin.medi-folio",
    "~/Library/Caches/dev.homin.medi-folio",
    "~/Library/Preferences/dev.homin.medi-folio.plist",
  ]
end
