cask "cran" do
  version "1.0.1"
  sha256 "3e290501464b3cbc8ed1b89da0483fe4eb65b77e625537cc2702561c02002816"

  url "https://github.com/jcalixte/cran/releases/download/v#{version}/Cran-#{version}.zip",
      verified: "github.com/jcalixte/cran/"
  name "Cran"
  desc "Keyboard-driven screenshots, compressed before they are handed over"
  homepage "https://github.com/jcalixte/cran"

  # The Compression: Cran borrows both from Homebrew and refuses a Capture without them.
  depends_on formula: ["pngquant", "oxipng"]
  depends_on macos: :sonoma

  app "Cran.app"

  uninstall quit:       "dev.apoena.cran",
            login_item: "Cran"

  zap trash: [
    "~/Library/Caches/dev.apoena.cran",
    "~/Library/Preferences/dev.apoena.cran.plist",
  ]

  caveats <<~EOS
    Cran answers ⌘⇧3 and ⌘⇧4, so macOS must stop answering them first:
      System Settings → Keyboard → Keyboard Shortcuts → Screenshots,
      untick "Save picture of screen as a file" and "Save picture of selected area as a file".

    The first Capture asks for Screen Recording. Grant it, then quit and reopen Cran.
  EOS
end
