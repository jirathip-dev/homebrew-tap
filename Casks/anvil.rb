cask "anvil" do
  arch arm: "aarch64"

  version "build-5f3a129"
  sha256 "ea37819c879a32f761f3cf38d72606d8af78ea51418391adaadd8fde3b14e6e5"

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
