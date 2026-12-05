cask "apoena-store" do
  version "0.1.1"
  sha256 "4e3f476c7d85ecc5339aa3d84e8c85d81d049469b414fbb18f7986fc1213b410"

  url "https://github.com/jcalixte/apoena-store/releases/download/v#{version}/ApoenaStore-#{version}.zip"
  name "Apoena Store"
  desc "Catalog of the jcalixte tap, with release notes for every skipped version"
  homepage "https://github.com/jcalixte/apoena-store"

  depends_on macos: :sonoma

  # No `uninstall quit:`: the store upgrades itself, and quitting it would kill the brew
  # process doing the upgrade. It offers "Relaunch to finish" instead.
  app "Apoena Store.app"

  zap trash: [
    "~/Library/Caches/dev.apoena.store",
    "~/Library/Preferences/dev.apoena.store.plist",
  ]
end
