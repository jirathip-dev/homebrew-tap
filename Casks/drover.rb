cask "drover" do
  arch arm: "aarch64"

  # commit: 91388a36d20fe5597b34619ef2522d8ef059b3b8
  version "build-91388a3"
  sha256 "08ff7dbec967049f1291ed796d235e0c0d2b35e1bc25e55cd61c575673520b84"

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
