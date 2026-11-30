#!/bin/sh
#
# iTerm2: link the Solarized Light dynamic profile and make it the default.
#

DIR="$(cd "$(dirname "$0")" && pwd)"
. "$DIR/../lib/link.sh"

PROFILES_DIR="$HOME/Library/Application Support/iTerm2/DynamicProfiles"
GUID="5D0A7E2C-6F1B-4C3E-9A8D-50A1A51D0001"

echo "Linking iTerm2 profile"
link "$DIR/SolarizedLight.json" "$PROFILES_DIR/SolarizedLight.json"

# New windows/tabs use this profile
defaults write com.googlecode.iterm2 "Default Bookmark Guid" -string "$GUID"

echo "Install complete (restart iTerm2 if the default doesn't switch)"
