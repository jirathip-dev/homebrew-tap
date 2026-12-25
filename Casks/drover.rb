cask "drover" do
  arch arm: "aarch64"

  # commit: de590d2218e01f45a67b36a7a2770f350ced8057
  version "build-de590d2"
  sha256 "b3384d374206561fa9114ff14af6dfc8646080b4fc52f1ec027ffe5ab389c230"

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
