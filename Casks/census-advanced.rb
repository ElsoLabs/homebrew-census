cask "census-advanced" do
  version "0.10.0"
  sha256 "3e8dc229fb4d529669df0fcf909ae44a11ff6cf149aa44583ce4e7244f2ad057"

  url "https://elsolabs.com/census/downloads/Census%20-%20Advanced-#{version}.dmg"
  name "Census - Advanced"
  desc "A full count of what is on your Mac"
  homepage "https://elsolabs.com/census/advanced/"

  depends_on arch: :arm64

  # `:sonoma` already means "sonoma or newer". The string form ">= :sonoma"
  # is deprecated and makes brew print a warning naming this tap on every tap.
  depends_on macos: :sonoma

  # So `brew upgrade` can see a new version at all.
  #
  # Without this the cask only ever changes when somebody edits the tap, and
  # `brew upgrade --cask` has nothing to compare against — every installed copy
  # sits on the version it was installed with, silently. The feed it reads is
  # the same file the app's own Check for Updates reads, so the two can never
  # disagree about what the current version is.
  livecheck do
    url "https://elsolabs.com/census/advanced/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  app "Census - Advanced.app"

  # So `census-advanced --scan` works in a terminal.
  #
  # The tool is its own program inside the bundle, not the app answering to
  # arguments. The app holds Full Disk Access and takes no arguments in a
  # release build; the tool reads what the terminal running it may read.
  #
  # Homebrew only. Somebody who took the disk image gets the long path, which
  # the page states rather than hides.
  binary "#{appdir}/Census - Advanced.app/Contents/MacOS/census", target: "census-advanced"

  # Everything this app writes. Listed so an uninstall leaves nothing behind.
  zap trash: [
    "~/Library/Preferences/com.elsolabs.censusadvanced.plist",
    "~/Library/Application Support/Inventory-advanced",
  ]
end
