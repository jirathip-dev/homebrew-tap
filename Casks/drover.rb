cask "drover" do
  arch arm: "aarch64"

  # commit: 7386c86d0632b1ce01053d680123670ab9037909
  version "build-7386c86"
  sha256 "c6eb29fa2f8a4e4bfebc1dcf05d2a9d90a794190f86fd2ecf6130d5c0d380869"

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
