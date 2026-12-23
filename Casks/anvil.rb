cask "anvil" do
  arch arm: "aarch64"

  version "build-365235d"
  sha256 "01ef2c952c6d0fc5f3f1f431ca8c0b3ffd355e3b2f0b84dc0e3c6763b70e7eff"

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
