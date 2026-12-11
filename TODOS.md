# TODO

- opening an image through dolphin in workspace 1 opens the image in workspace 3, fix. at the time
  of testing i had 2 windows open on workspace 1 and thye wre tiled

- update nixpkgs url (claude code remote control doesnt work cause current claude code is outdated)

- currently my flakes use different nixpkgs revisions which means i reinstall packages of different
  versions depending on flake, i should pin it for all my flakes and reinstall.

- need to clean my generations

- need to have 1 shared color palette for the whole system so nothing feels out of place, i like
  gruvbox and bark

- maybe neon outline, i liked noir-dark-global-6 color palette on kde

- cursor in bare kitty changes style (insert and normal) whereas in tmux it doesn't, pick one and
  use in both

- make workspaces in waybar be named after the currently focused application and also add icon of
  focused application

- need a way to sometimes open windows as tiled and sometimes as floating because for zathura +
  latex workflow i want it to be floating so i can alt tab, there are more cases like this, but
  sometimes i wanna use tiling

- gh, lazygit

- when i open claude in nvim buffer i want it to open in same tmux pane as the claude and when i
  exit nvim it should go back to the claude prompt

- explore `sudo nixos-rebuild` possible subcommands, it has some pretty cool stuff like build-image,
  builv-vm, etc.

- install nix-index

- need to add uni-assignment that has latex and python and then add main.tex into latex and
  uni-assignment templates

- add direnv

- add proper CLAUDE.md and settings.json, guardrails

- flake.nix should determine my system from hardware-configuration.nix or something, i shouldnt have
  to hardcode it.

- setup vim fugitive for more granular staging

- clean up and document the latex packages

- setup latex snippets eventually

- java setup with ftplugin is deprecated for now, will fix next time i need it.
