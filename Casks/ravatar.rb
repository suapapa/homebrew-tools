# typed: false
# frozen_string_literal: true

cask "ravatar" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.1"
  sha256 arm:   "c1e7e95857843ff8cfcbdf51692bf52ed71e79abfc0d402a8aefe148446a0e76",
         intel: "60329f91fdc5b69a3a9405d5477f984bde1986a85fc4df880e66718f49fd4dbe"

  url "https://github.com/suapapa/ravatar/releases/download/v#{version}/Ravatar-#{version}-#{arch}.dmg"
  name "Ravatar"
  desc "Live2D-style transparent desktop avatar overlay for macOS"
  homepage "https://github.com/suapapa/ravatar"

  depends_on macos: :ventura

  app "Ravatar.app"
  binary "#{appdir}/Ravatar.app/Contents/MacOS/ravatar"

  zap trash: [
    "~/Library/Application Support/io.ravatar.ravatar",
    "~/Library/Caches/io.ravatar.ravatar",
    "~/Library/Preferences/io.ravatar.ravatar.plist",
  ]
end
