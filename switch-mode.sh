#!/bin/bash

MODE=$1

# Helper function to add apps safely
add_app() {
  if [ -d "$1" ]; then
    defaults write com.apple.dock persistent-apps -array-add "<dict><key>tile-data</key><dict><key>file-data</key><dict><key>_CFURLString</key><string>$1</string><key>_CFURLStringType</key><integer>0</integer></dict></dict></dict>"
  fi
}

# Find Safari regardless of macOS version
SAFARI_PATH="/Applications/Safari.app"
[ ! -d "$SAFARI_PATH" ] && SAFARI_PATH="/System/Volumes/Preboot/Cryptexes/App/System/Applications/Safari.app"

defaults write com.apple.dock persistent-apps -array

if [ "$MODE" == "work" ]; then
  echo "Activating Work / Dev Mode..."
  APPS=(
    "$SAFARI_PATH"
    "/Applications/Vivaldi.app"
    "/System/Applications/Utilities/Terminal.app"
    "/Applications/Python 3.14/IDLE.app"
    "/System/Applications/Notes.app"
    "/System/Applications/System Settings.app"
  )
  for app in "${APPS[@]}"; do add_app "$app"; done

  # Show file extensions & hidden files for coding
  defaults write NSGlobalDomain AppleShowAllExtensions -bool true
  defaults write com.apple.finder AppleShowAllFiles -bool true

  # Close distracting apps quietly
  osascript -e 'quit app "Music"' -e 'quit app "Messages"' 2>/dev/null

elif [ "$MODE" == "classic" ]; then
  echo "Activating Classic 2014 Mode..."
  APPS=(
    "/System/Applications/Launchpad.app"
    "/System/Applications/Mission Control.app"
    "$SAFARI_PATH"
    "/System/Applications/Mail.app"
    "/System/Applications/Contacts.app"
    "/System/Applications/Calendar.app"
    "/System/Applications/Notes.app"
    "/System/Applications/Reminders.app"
    "/System/Applications/Maps.app"
    "/System/Applications/Messages.app"
    "/System/Applications/FaceTime.app"
    "/System/Applications/Photo Booth.app"
    "/System/Applications/Music.app"
    "/System/Applications/Books.app"
    "/System/Applications/App Store.app"
    "/System/Applications/System Settings.app"
  )
  for app in "${APPS[@]}"; do add_app "$app"; done

  # Hide hidden dot-files for a clean desktop look
  defaults write com.apple.finder AppleShowAllFiles -bool false
else
  echo "Usage: workmode | classicmode"
  exit 1
fi

killall Dock
killall Finder
echo "Done! Switched to $MODE mode."
