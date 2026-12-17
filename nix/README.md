# Nix

NixOS hosts: `vm` (QEMU test VM) and `lenovo` (IdeaPad Gaming 3i, 15arh05).

## Layout

| File | Purpose |
| ---- | ------- |
| `flake.nix` | Flake inputs + host entries |
| `vm.nix` | Host `nixvm` — QEMU VM |
| `lenovo.nix` | Host `lenovo` — IdeaPad Gaming 3i (nixos-hardware `lenovo-ideapad-15arh05`) |
| `system.nix` | Shared system base (user, i3, networking) |
| `home.nix` | Shared Home Manager config |
| `zsh/` | ZSH module (Home Manager) |
| `i3config` | i3 config, copied by Home Manager |

Each machine's hostname doubles as its username (`nixvm`, `lenovo`).

## VM

```bash
$ nix build ./#nixosConfigurations.vm.config.system.build.vm
$ sudo ./result/bin/run-nixvm-vm
```

Or run `./nix-vm.sh`.

## Lenovo

After partitioning, set the filesystem labels in `lenovo.nix` (check with `lsblk -f`), then:

```bash
$ sudo nixos-rebuild switch --flake .#lenovo
```
