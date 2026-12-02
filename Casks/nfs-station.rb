# typed: false
# frozen_string_literal: true

cask "nfs-station" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.1"
  sha256 arm:   "d03ad17ae057a3e24b9e50bfebd6ee2ae28f93258c9597c404b37339b8b06e87",
         intel: "fac45323cd3b7b1ae2ba9da2ce348256db92e2d3e99611b3af9a0c3d6d6019cb"

  url "https://github.com/suapapa/nfs-station/releases/download/v0.5.1/nfs-station-0.5.1-#{arch}.dmg"
  name "NFS Station"
  desc "Pure Rust + GPUI desktop app for managing NFS mounts"
  homepage "https://github.com/suapapa/nfs-station"

  depends_on macos: :ventura

  app "NFS Station.app"

  zap trash: "~/Library/Application Support/nfs-station"
end
