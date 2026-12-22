cask "drover" do
  arch arm: "aarch64"

  # commit: 12e814ab3e50ca88989a0fc9fc335f7f3f7e180a
  version "build-12e814a"
  sha256 "716398486b9c08b98a91b8acaf4dbd871bfb4edd7d7663ff2bfa34d5cac3ecf5"

  url "https://github.com/jirathip-dev/drover-ui/releases/download/#{version}/Drover-#{version}-#{arch}.dmg"
  name "Drover"
  desc "Native macOS GPUI desktop client for the Drover autonomous dev harness"
  homepage "https://github.com/jirathip-dev/drover-ui"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Drover.app"

  zap trash: [
    "~/.config/drover-desktop",
  ]
end
