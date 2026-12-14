cask "orbit-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.7.2"
  sha256 arm:   "633644edde875818385ea5b34f6e0b23622c574de93f240e1f9c8e3a570e8124",
         intel: "7a6178ed653ec5c275b7960f8125b1d621c67f80ea350b884679cfbf73abc219"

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
