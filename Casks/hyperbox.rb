# The source of this file is packaging/homebrew/hyperbox.rb in https://github.com/daedlock/hyperbox.
# packaging/publish-manifest.sh sets the version and the checksums for a release.
cask "hyperbox" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.71"
  sha256 arm:   "25f7674299efdedc098870f1ed3f5f1f553bfc4f0afeaf79906448a57fa0763d",
         intel: "bd559fcca8c85a6144c3b22eeb5e06d790f62d7b84cfb8a4cf6f40fdb6b242bf"

  url "https://github.com/daedlock/hyperbox/releases/download/v#{version}/Hyperbox-#{version}-macos-#{arch}.dmg"
  name "Hyperbox"
  desc "Hyper fast email client for the modern human, written in Rust"
  homepage "https://hyperbox.email/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself (Velopack).
  auto_updates true
  depends_on macos: :sequoia

  app "Hyperbox.app"

  zap trash: [
    "~/.hyperbox",
    "~/Library/Saved Application State/email.hyperbox.Hyperbox.savedState",
  ]

  caveats <<~EOS
    Hyperbox is not yet notarized by Apple. The first time you open it, macOS stops it:
    open System Settings > Privacy & Security and click "Open Anyway".
    See https://github.com/daedlock/hyperbox/blob/main/docs/install.md
  EOS
end
