# caffeinate -i /bin/bash -c "$(curl -fsSL https://github.com/MaxCan-Code/MaxCan-Code/wiki/initrc.sh)"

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

mkdir -p ~/.vim/pack/plugins/start
cd ~/.vim/pack/plugins/start
for i in RRethy/vim-illuminate gtakac/vim-hardtime dhruvasagar/vim-dotoo
do
	git clone --depth 1 https://github.com/$i
done

/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

brew install -q zsh-syntax-highlighting zsh-autosuggestions

cd ~/Documents
git clone --depth 5 https://github.com/MaxCan-Code/MaxCan-Code.wiki

cd MaxCan-Code.wiki
ln -sf ~+/{.vimrc,.zshrc,.qutebrowser} ~
# ln -sf ~+/.* ~

brew install -q sublime-text homebrew/cask-versions/sublime-merge-dev
subl ss.sh
# open /Applications/Sublime*
ln -sf ~+/User-subl/* ~/Library/'Application Support/Sublime Text 3'/Packages/User

brew install -q amethyst honer joshjon-nocturnal github

cd /Applications
open Amethyst.app Honer.app Nocturnal.app 'GitHub Desktop.app'

brew install -q qutebrowser docker-edge paraview #zotero-beta
# https://www.zotero.org/support/dev_builds
open Docker.app ParaView*.app qutebrowser.app #Zotero.app

