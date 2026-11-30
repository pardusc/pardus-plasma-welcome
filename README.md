# pardus-plasma-welcome

Pardus community customizations for the KDE Plasma Welcome Center.

This project does **not** fork, patch, or replace `plasma-welcome`. It uses the
distro extension points provided by upstream:

- `/usr/share/plasma/plasma-welcome/extra-pages/` for the Pardus community page
- `/usr/share/plasma/plasma-welcome/intro-customization.desktop` for the Pardus
  introduction on the standard Welcome page
- `LiveEnvironment` and `LiveInstaller` in the live user's
  `~/.config/plasma-welcomerc` for the live installer experience

The same model is used by Fedora's `plasma-welcome-fedora` package.

## Packages

- `pardus-plasma-welcome` — architecture-independent data package. It can be
  installed on the live image and on the installed system.
- `pardus-plasma-welcome-live` — live-session integration. It installs a
  `live-config` hook that writes the live user's `plasma-welcomerc`. It is meant
  to be installed only in the live image and removed from the installed system
  by Calamares.

## Live behavior

The hook writes:

```ini
[General]
LiveEnvironment=true
LiveInstaller=install-pardus
```

The upstream KDED autoload module then launches
`plasma-welcome --live-environment`. The built-in live page appears first and
shows the installer icon for `install-pardus.desktop`, which launches Calamares.

No files are installed into `/home` by the packages, and no `postinst` script is
used. The live configuration is created at live boot by the `live-config` hook.

## Build

```sh
sudo apt install devscripts equivs
mk-build-deps --install
dpkg-buildpackage -us -uc -b
```

## Distribution integration

- Add `pardus-plasma-welcome` to the KDE desktop metapackage.
- Add `pardus-plasma-welcome-live` to the live image.
- Add `pardus-plasma-welcome-live` to Calamares' `packages.conf` removal list.
- Ensure `install-pardus.desktop` is present in the live image and that
  `pardus-calamares-settings` depends on `pkexec`.

## Maintainers

- Kerem Durgut (@KeremDurgut)
- Aliberk Sandıkçı (@asandikci)
- Edip Hazuri (@Vilez0)
- Fatih Altun (@fthaltun)
- Yunus Erdem Ergül (@qewer33)
- Yusuf Düzgün (@ysfduzgun)

See [CONTRIBUTING.md](CONTRIBUTING.md) for contribution guidelines.

## License

GPL-3.0-or-later. See [LICENSE](LICENSE).
