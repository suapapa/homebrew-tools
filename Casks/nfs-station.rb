# typed: false
# frozen_string_literal: true

cask "nfs-station" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.1-rc"
  sha256 arm:   "b9cc0f51a9b022311b4e8a89c20ad0cf7999f6d23f795b92e6f3120d61712512",
         intel: "fe3457b38d3f8ad250589db5b7dc3aba12fc38dfde29653b0628bafb354331ec"

  url "https://github.com/suapapa/nfs-station/releases/download/v0.5.1-rc/nfs-station-0.5.1-rc-#{arch}.dmg"
  name "NFS Station"
  desc "Pure Rust + GPUI desktop app for managing NFS mounts"
  homepage "https://github.com/suapapa/nfs-station"

  depends_on macos: :ventura

  app "NFS Station.app"

  zap trash: "~/Library/Application Support/nfs-station"
end
