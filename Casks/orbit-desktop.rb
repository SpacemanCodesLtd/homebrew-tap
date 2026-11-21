cask "orbit-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.7.0"
  sha256 arm:   "995bad4bfed07ea5bf6d4f982f3660278ef7df523637d838114ff7d1c0496470",
         intel: "ffbcd6088fe16a0b044cbe7030148ef78899a96ba362ebd703438ce0ad249516"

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
