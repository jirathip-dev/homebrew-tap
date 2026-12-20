cask "anvil" do
  arch arm: "aarch64"

  version "build-1aa3576"
  sha256 "d6eaef054c95a4e3359d5300a5996d26a6dfad84547776cfc93f6478cc7a8b94"

  url "https://github.com/jirathip-dev/anvil-ui/releases/download/#{version}/Anvil-#{version}-#{arch}.dmg"
  name "Anvil"
  desc "Native macOS GPUI desktop client for the Anvil local git forge"
  homepage "https://github.com/jirathip-dev/anvil-ui"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Anvil.app"

  zap trash: [
    "~/.config/anvil-desktop",
  ]
end
