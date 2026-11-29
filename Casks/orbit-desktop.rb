cask "orbit-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.7.1"
  sha256 arm:   "7ca97826fbee6f48d7c9d5f376420badb92bc9f9006dadf2a836b6bebf70949b",
         intel: "64d9b207dec67b0bafbe612a47c36a4e996cd2d69bb1d4e2402234655348411d"

  url "https://updates.orbitdesktop.com/Orbit-#{version}-#{arch}.dmg"
  name "Orbit"
  desc "Local project workspace for developers"
  homepage "https://orbitdesktop.com/"

  livecheck do
    url "https://updates.orbitdesktop.com/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  conflicts_with cask: "orbit"
  depends_on macos: :ventura

  app "Orbit.app"

  uninstall quit: "com.spacemancodes.orbit"
end
