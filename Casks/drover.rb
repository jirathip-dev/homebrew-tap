cask "drover" do
  arch arm: "aarch64"

  # commit: 812ec97a2d475bec97728587882787a8af0ee1a1
  version "build-812ec97"
  sha256 "c756d3a20612c3783d3f89fafb76f2db9b5e2d1621e4694584e9df2486feb01c"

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
