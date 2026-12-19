cask "solidtimebar" do
  version "2.1.0"
  sha256 "1bd90f5d0cb7534faac16b04f6750158828446c723902d9ffe0fe51e2d6219b6"

  url "https://github.com/krohn/macos-solidtimebar/releases/download/v#{version}/SolidtimeBar-#{version}.dmg"
  name "SolidtimeBar"
  desc "Menu bar app showing today's tracked time from a Solidtime instance"
  homepage "https://github.com/krohn/macos-solidtimebar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "SolidtimeBar.app"

  uninstall quit: "io.krohn.solidtimebar"

  zap trash: [
    "~/Library/Application Support/SolidtimeBar",
    "~/Library/Preferences/io.krohn.solidtimebar.plist",
  ]

  caveats <<~EOS
    The app is not notarized, so macOS blocks the first launch. Allow it once under
    System Settings → Privacy & Security → Open Anyway, or remove the quarantine flag:
      xattr -dr com.apple.quarantine #{appdir}/SolidtimeBar.app

    The API token is stored in the login keychain (item "SolidtimeBar");
    `brew uninstall --zap` does not remove it.
  EOS
end
