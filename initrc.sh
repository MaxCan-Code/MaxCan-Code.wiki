# /bin/bash -c "$(curl -fsSL https://github.com/MaxCan-Code/MaxCan-Code/wiki/initrc.sh)"

# https://stackoverflow.com/a/56137655
# defaults read com.apple.dock
defaults write com.apple.dock mineffect -string 'scale'
defaults delete com.apple.dock persistent-apps
defaults delete com.apple.dock persistent-others

defaults write com.apple.dock show-process-indicators -bool false
defaults write com.apple.dock show-recents -bool false
defaults write com.apple.dock tilesize -int 1
killall Dock

# https://github.com/sqrthree/defaults-write#always-show-hidden-files-in-the-finder
defaults write com.apple.finder AppleShowAllFiles -bool true
killall Finder

/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

mkdir ~/Documents/GitHub
cd ~/Documents/GitHub
git clone --depth 5 https://github.com/MaxCan-Code/MaxCan-Code.wiki

cd ~/Documents/GitHub/MaxCan-Code.wiki
ln -s .zshrc ~
ln -f .qutebrowser .vimrc ~

brew install -q sublime-text homebrew/cask-versions/sublime-merge-dev
subl ss.sh
# open /Applications/Sublime*
ln -f User-subl/* ~/'Library/Application Support/Sublime Text 3/Packages/User'

brew install -q amethyst honer joshjon-nocturnal github

cd /Applications
open Amethyst.app Honer.app Nocturnal.app 'GitHub Desktop.app'

brew install -q qutebrowser docker-edge paraview #zotero-beta
# https://www.zotero.org/support/dev_builds
open Docker.app ParaView*.app qutebrowser.app #Zotero.app

# https://stackoverflow.com/a/27393574
# cd fenics-tutorial
# git remote set-branches origin '*'
# git remote add upstream https://github.com/JSS95/fenics-tutorial -t tutorial_updated
