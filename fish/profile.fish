set -U fish_greeting ''

set -gx BUN_INSTALL "$HOME/.bun"
# Node version manager
set -gx FNM_INSTALL "$HOME/.fnm"

set -gx PATH $HOME/.local/bin \
             $HOME/.ghcup/bin \
             $HOME/.cabal/bin \
             $HOME/.dotnet/tools \
             $HOME/.cargo/bin \
             $HOME/.nix-profile/bin \
             $FNM_INSTALL \
             $BUN_INSTALL \
             $PATH

set -gx EDITOR "nvim"

# Opam
test -r $HOME/.opam/opam-init/init.fish && . $HOME/.opam/opam-init/init.fish > /dev/null 2> /dev/null || true

set -q GHCUP_INSTALL_BASE_PREFIX[1]; or set GHCUP_INSTALL_BASE_PREFIX $HOME ; set -gx PATH $HOME/.cabal/bin /home/blake/.ghcup/bin $PATH # ghcup-env


test -r $HOME/.config/fish/conf.d/mise.fish && source $HOME/.config/fish/conf.d/mise.fish
