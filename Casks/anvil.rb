cask "anvil" do
  arch arm: "aarch64"

  version "build-4662f53"
  sha256 "27e6e5091085c31110622c207b3e114fdd4f81ce341a85322b0eb3351b840efd"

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
