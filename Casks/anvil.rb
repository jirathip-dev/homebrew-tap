cask "anvil" do
  arch arm: "aarch64"

  version "build-79f6331"
  sha256 "e5e25f9606e108e31bbde0d8950996409263960333a203b191d9811b1911b958"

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
