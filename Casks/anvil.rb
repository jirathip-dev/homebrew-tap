cask "anvil" do
  arch arm: "aarch64"

  version "build-6b731bb"
  sha256 "06de70a866ad5fc215fc8b14b29760ecf85d112d7b7c48d4b80b0d2c7f38522b"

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
