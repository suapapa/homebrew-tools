# typed: false
# frozen_string_literal: true

cask "gaksi" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.3"
  sha256 arm:   "4839d653d5c66d6f76820048ce1ae38f4e21551cd57c3d367c34625761228470",
         intel: "76fd1d7c094eca0a56787df7844476fbdb38ccd7914dd5b01f0b36ae959e9d96"

  url "https://github.com/suapapa/gaksi/releases/download/v#{version}/Gaksi-#{version}-#{arch}.dmg"
  name "Gaksi"
  desc "Live2D-style transparent desktop avatar overlay for macOS"
  homepage "https://github.com/suapapa/gaksi"

  depends_on macos: :ventura

  app "Gaksi.app"
  binary "#{appdir}/Gaksi.app/Contents/MacOS/gaksi"

  zap trash: [
    "~/Library/Application Support/dev.homin.gaksi",
    "~/Library/Caches/dev.homin.gaksi",
    "~/Library/Preferences/dev.homin.gaksi.plist",
  ]
end
