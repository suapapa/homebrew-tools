# typed: false
# frozen_string_literal: true

cask "gaksi" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.3"
  sha256 arm:   "044394bcca71bbfc12455360e466591c0a66c4a3cd4377838c4cc03b3245f13f",
         intel: "d12b6d9a02165ed72736f1fa06f65633c17234478c1c4c639d533cdecf533456"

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
