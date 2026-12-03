# typed: false
# frozen_string_literal: true

cask "nfs-station" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.2"
  sha256 arm:   "ad3e3a8a178801b0f85421bf02865cd4b027d4b2663119ccba03ac64be6fd012",
         intel: "38f3d78f5e9f416c363ab78b3bbd8034cf73aa7cf8efd494dd9dcabcd101675f"

  url "https://github.com/suapapa/nfs-station/releases/download/v0.5.2/nfs-station-0.5.2-#{arch}.dmg"
  name "NFS Station"
  desc "Pure Rust + GPUI desktop app for managing NFS mounts"
  homepage "https://github.com/suapapa/nfs-station"

  depends_on macos: :ventura

  app "NFS Station.app"

  zap trash: "~/Library/Application Support/nfs-station"
end
