cask "drover" do
  arch arm: "aarch64"

  # commit: ffaed7e281cfab8d18925ecdbecff3ee2074d848
  version "build-ffaed7e"
  sha256 "2085f6415a53c25ec08033dce8eaad4ac64c6c88505e877a85d230d9c31e16a8"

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
