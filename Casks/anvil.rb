cask "anvil" do
  arch arm: "aarch64"

  version "build-2c30985"
  sha256 "0414a626a1f0db358bd25e2cd69bb7eba47e0c06e2c4989e6d5f8487dce288f3"

  url "https://github.com/jirathip-dev/anvil-ui/releases/download/#{version}/Anvil-#{version}-#{arch}.dmg"
  name "Anvil"
  desc "Native macOS GPUI desktop client for the Anvil local git forge"
  homepage "https://github.com/jirathip-dev/anvil-ui"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Anvil.app"

  zap trash: [
    "~/.config/anvil-desktop",
  ]
end
