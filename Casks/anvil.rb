cask "anvil" do
  arch arm: "aarch64"

  version "build-f791379"
  sha256 "dd21e53b5e05f7d2003248a9f76baed10782875b73ad46ba2ae06f1568b60803"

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
