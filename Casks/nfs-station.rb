# typed: false
# frozen_string_literal: true

cask "nfs-station" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.3"
  sha256 arm:   "cca915d15935e44b85b8486c549030273ca187628a0d6d65c337faea2617cb92",
         intel: "3dd9c48978e027b3deef4c84a3c8ffd86368c7d9658052b094e855fdd3ee18df"

  url "https://github.com/suapapa/nfs-station/releases/download/v0.5.3/nfs-station-0.5.3-#{arch}.dmg"
  name "NFS Station"
  desc "Pure Rust + GPUI desktop app for managing NFS mounts"
  homepage "https://github.com/suapapa/nfs-station"

  depends_on macos: :ventura

  app "NFS Station.app"

  zap trash: "~/Library/Application Support/nfs-station"
end
