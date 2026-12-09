# typed: false
# frozen_string_literal: true

cask "medi-folio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.2"
  sha256 arm:   "6c28ed549c0e1c3e5bd9a47c0df2e3560bb9b9ed88169d62095b54ffe0101740",
         intel: "599c8bd8a51b4ab7085ece04654711581a768291726b46a7d78ffa5f3a572eae"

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
