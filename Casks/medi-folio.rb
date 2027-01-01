# typed: false
# frozen_string_literal: true

cask "medi-folio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.4"
  sha256 arm:   "37a905e27661f2eaab80f075b42e5018f439b01fbed1c0ca855b8c190102ab1d",
         intel: "e2f7513055f9a27cc884aae1f127c45bb113f18a979ffbbf3f91f131427dc2f3"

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
