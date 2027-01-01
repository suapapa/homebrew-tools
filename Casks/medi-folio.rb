# typed: false
# frozen_string_literal: true

cask "medi-folio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.4"
  sha256 arm:   "64b9a2bdecdd4630682fb22f612da555fdc7b54b36f7e84ae36efa23b5a34bfc",
         intel: "234d025b95ec1f68e1e92192c41120d006f998464aaf1a4d26efc192377f2d84"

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
