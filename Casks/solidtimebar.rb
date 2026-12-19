cask "solidtimebar" do
  version "2.2.1"
  sha256 "338170c57db961c01e7a2bac02232ee7259bba10f8fe03a92e2999fe7f56111f"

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
