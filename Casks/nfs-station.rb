# typed: false
# frozen_string_literal: true

cask "nfs-station" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.0"
  sha256 arm:   "225d7b8e2f02938b553f640f5f8cac8e35bc7be2d2c0bc957311f612610be1fb",
         intel: "83a21878db518bf7287b9146d0dd338f77326dcd34c450ce0a29f0b0ba6f2a8b"

  url "https://github.com/suapapa/nfs-station/releases/download/v#{version}/nfs-station-#{version}-#{arch}.dmg"
  name "NFS Station"
  desc "Pure Rust + GPUI macOS desktop app for managing NFS mounts"
  homepage "https://github.com/suapapa/nfs-station"

  depends_on macos: :ventura

  app "NFS Station.app"

  zap trash: [
    "~/Library/Application Support/nfs-station",
  ]
end
