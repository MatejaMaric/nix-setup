## How to use:

### NixOS:

This command is all you need:

```bash
sudo nixos-rebuild switch --flake ~/nix-setup/.#
```

Or, if you want to reformat the entire hard drive and install the system using [disko-install](https://github.com/nix-community/disko/blob/master/docs/disko-install.md):

```bash
# password for full disk encryption
echo "changeme" > /tmp/secret.key

sudo nix \
--extra-experimental-features "nix-command flakes" \
run 'github:nix-community/disko/latest#disko-install' -- \
--write-efi-boot-entries \
--flake github:MatejaMaric/nix-setup#thinkpad-t490 \
--disk main /dev/nvme0n1

sudo umount -R /mnt

sudo zpool export rpool
```

However, if you find that disko-install is having issues with RAM and therefor the OOM Killer, you can use this:

```bash
# password for full disk encryption
echo "changeme" > /tmp/secret.key

sudo nix \
--experimental-features "nix-command flakes" \
run github:nix-community/disko/latest -- \
--mode destroy,format,mount \
--flake github:MatejaMaric/nix-setup#thinkpad-t490

sudo nixos-install --flake github:MatejaMaric/nix-setup#thinkpad-t490

sudo umount -R /mnt

sudo zpool export rpool
```

## How to update packages:

You can update the flake using this command, which is going to update the flake lock file:

```bash
nix flake update
```

After than you can update the system itself by switching into the flake with
`nixos-rebuild switch`.

You can also use this, if you are feeling too lazy to commit the changes yourself:

```
nix flake update --commit-lock-file
```

## How to update a single flake input:

Here's an example for updating `nixpkgs-unstable`:

```bash
nix flake update nixpkgs-unstable
```

## How to optimise storage:

List all of the available generations:

```bash
sudo nix-env --list-generations --profile /nix/var/nix/profiles/system
```

Remove all but the current generation:

```bash
sudo nix-collect-garbage -d
```

Garbage collect unneeded entires:

```bash
nix-store --gc
```

Optimise the store by manually running the command (potentially long operation):

```bash
sudo nix-store --optimise
```
For more checkout the [documentation](https://nixos.wiki/wiki/Storage_optimization).
