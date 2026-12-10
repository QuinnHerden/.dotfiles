# Manual Configurations

One-time, click-through setup that cannot be expressed in Nix (recovery-mode steps, GUI app preferences, hardware enrollment). Run after `.switch`.

The macOS apps below are installed declaratively as homebrew casks. The ones listed here are in `nix/modules/packages/ops.nix`; casks overall are spread across several `nix/modules/packages/*.nix` files. Keep this list in sync with those.

## NixOS

### System

#### YubiKey

##### Add Pin to YubiKey(s)

- `nix-shell -p yubikey-manager`
- `ykman fido access change-pin`

##### Add YubiKey(s) to Current User

first key:

- `nix-shell -p pam_u2f`
- `mkdir -p ~/.config/Yubico`
- `pamu2fcfg > ~/.config/Yubico/u2f_keys`

for additional keys:

- `pamu2fcfg -n >> ~/.config/Yubico/u2f_keys`

##### Test authentication

- `nix-shell -p pamtester`
- `pamtester login {username} authenticate`

## Darwin

### General

#### Amethyst

![](img/amethyst.png)

#### Cryptomator

![](img/cryptomator-0.png)
![](img/cryptomator-1.png)

#### Hidden Bar

![](img/hidden-bar.png)

#### Rocket

![](img/rocket.png)

#### Scroll Reverser

![](img/scroll-reverser.png)

### uv tools

CLI tools installed with `uv tool` rather than Nix. Reinstall after a fresh machine setup:

- `uv tool install 'beets[chroma,lastgenre,lyrics]>=2.4'`

  The extras are needed for the `chroma`, `lastgenre`, and `lyrics` plugins to load. `chroma` needs `fpcalc` and `badfiles` needs `flac`, both from Nix (`chromaprint` and `flac` in `extra.nix`). beets itself comes from uv, not nixpkgs, because the pinned nixpkgs beets (2.3.1) predates the `musicbrainz` plugin added in 2.4.

- Create `~/.config/beets/local.yaml` with `directory: /path/to/music/library`

  Untracked because the library path is machine-specific. `config.yaml` pulls it in via `include`.

### System

#### Sound Control

1. Boot into Recovery Mode
2. Select Options
3. Open Terminal from the Utilities menu
4. Run `spctl kext-consent add LDG5AR2ES5`
5. Run `reboot`

#### YubiKey

- Set up PIV
- Change user's password
