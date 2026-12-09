# typed: false
# frozen_string_literal: true

cask "medi-folio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.1"
  sha256 arm:   "6aeeef9ba65e678823186b3e1b09caf191cb6b644691a75b3bffaf231ef50e10",
         intel: "e5889843c0313108f2a58879034fa87d43138d5dd27b50a400c9fbcfae0a72d6"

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
