# Ensure the script exits if any command fails
set -e

# git config preferences
git config --global core.editor "vim"
echo "set global editor to vim"

# Update the local package index
sudo apt-get update

# Install packages without user prompts
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y neovim fzf ripgrep

mkdir -p ~/.config/nvim
# install vim/neovim dotfiles into their homes
curl https://raw.githubusercontent.com/alfrdmalr/dotfiles/refs/heads/main/.vimrc > ~/.vimrc
curl https://raw.githubusercontent.com/alfrdmalr/dotfiles/refs/heads/main/.config/nvim/init.vim > ~/.config/nvim/init.vim
# install vim-plug
curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim

# install gopls
GOBIN="$HOME/.local/bin" go install golang.org/x/tools/gopls@latest
