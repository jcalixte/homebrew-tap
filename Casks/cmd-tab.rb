cask "cmd-tab" do
  version "0.1.0"
  sha256 "01288fa548fa44b2cc6afa72f46d70d13251a59ad59c178f98858901a0c8d552"

  url "https://github.com/jcalixte/cmd-tab/releases/download/v#{version}/CmdTab-#{version}.zip"
  name "CmdTab"
  desc "Cmd+Tab switcher that lists windows, with previews"
  homepage "https://github.com/jcalixte/cmd-tab"

  depends_on macos: :sonoma

  app "CmdTab.app"

  uninstall quit:       "dev.apoena.cmdtab",
            login_item: "CmdTab"

  zap trash: [
    "~/Library/Caches/dev.apoena.cmdtab",
    "~/Library/Preferences/dev.apoena.cmdtab.plist",
  ]

  caveats <<~EOS
    CmdTab needs two permissions, asked for on first launch:
      Accessibility    to intercept Cmd+Tab and raise the window you pick
      Screen Recording to read window titles and capture previews
    Screen Recording takes effect after a relaunch: quit and reopen CmdTab once granted.

    Turn on "Start at Login" from its menu bar icon.
  EOS
end
