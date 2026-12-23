cask "drover" do
  arch arm: "aarch64"

  # commit: c37e5c262bb7438439e1c56dde1f12355b3db91a
  version "build-c37e5c2"
  sha256 "109bbe8e60e8b30b5bbfa61cc1264fd731c5288667263a97fa40ffec6a286d07"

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
