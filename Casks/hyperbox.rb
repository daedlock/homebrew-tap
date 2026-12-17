# The source of this file is packaging/homebrew/hyperbox.rb in https://github.com/daedlock/hyperbox.
# packaging/publish-manifest.sh sets the version and the checksums for a release.
cask "hyperbox" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.64"
  sha256 arm:   "5114c61b121459ab9fea3f741a3572b9ec594ed738c34b564feb0ccfa465ef8c",
         intel: "a2d33f9f5b6d06b3fbe5e0943d6298255d36bb3791786e883cf6dde829bb09b4"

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
  depends_on macos: ">= :sequoia"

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
