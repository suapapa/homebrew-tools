# typed: false
# frozen_string_literal: true

cask "gaksi" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.0"
  sha256 arm:   "c7b02503e83042614e256fc21e7a9f529f6b2e3ee8e83ec33d1170243c87505d",
         intel: "afbdf9afe16a021a8aee27b856a89045c4af098a3c6a38ce97c2856307279133"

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
