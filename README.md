# pardus-plasma-welcome

Pardus community customizations for the KDE Plasma Welcome Center.

This project uses the distro extension points provided by upstream:

- `/usr/share/plasma/plasma-welcome/extra-pages/` for the Pardus community page
- `/usr/share/plasma/plasma-welcome/intro-customization.desktop` for the Pardus
  introduction on the standard Welcome page
- `LiveEnvironment` and `LiveInstaller` in the live user's
  `~/.config/plasma-welcomerc` for the live installer experience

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
sudo mk-build-deps --install
dpkg-buildpackage -us -uc -b
```

## Continuous integration

`.github/workflows/build.yml` builds both packages on every push and pull
request, runs `lintian`, and uploads the `.deb` files as workflow artifacts.
Pushes to `master` also update the rolling `current` GitHub release
("Latest release") with the built packages.

## Integration

See [docs/INTEGRATION.md](docs/INTEGRATION.md) for live-image and Calamares integration notes.

## License

GPL-3.0-or-later. See [LICENSE](LICENSE).
