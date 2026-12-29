# Distribution integration

`pardus-plasma-welcome` is a data-only package for the upstream Plasma
Welcome Center. `pardus-plasma-welcome-live` contains the live-session
configuration hook. The two packages are built from the same source tree.

## Live image

The live image must include both packages:

- `pardus-plasma-welcome`
- `pardus-plasma-welcome-live`

`pardus-plasma-welcome-live` depends on `live-config` and installs
`/usr/lib/live/config/0045-pardus-plasma-welcome`. The hook runs after the live
user is created and writes `~/.config/plasma-welcomerc` for that user.

The hook resolves the live username before writing anything. Pardus passes
`username=pardus` on the kernel command line while `live-config` exports
`LIVE_USERNAME=user` by default, so the hook parses `username=` and
`live-config.username=` from `LIVE_CONFIG_CMDLINE` (or `/proc/cmdline`) just
like `0030-user-setup`, then falls back to the user with UID 1000.

The live image must also contain:

- `plasma-welcome`
- `live-config`
- `pardus-calamares-settings`, which provides `install-pardus.desktop`
- `pkexec` and a working PolicyKit agent

If `install-pardus.desktop` is missing, the hook still enables live mode but
does not add the installer shortcut. It logs the problem and continues.

## Installed system

Only `pardus-plasma-welcome` should remain on the installed system. Add it to
the KDE desktop metapackage so a normal package installation includes the
Pardus pages.

`pardus-plasma-welcome-live` must be removed from the target by Calamares.
Add it to `etc/calamares/modules/packages.conf` in
`pardus-calamares-settings`:

```yaml
- 'pardus-plasma-welcome-live'
```

That package depends on `live-config`; the existing Calamares removal list
already removes `live-config`, so leaving the live package installed would
create a broken dependency on the target.

## Calamares installer shortcut

`install-pardus.desktop` is provided by `pardus-calamares-settings` and uses:

```ini
Exec=pkexec /usr/bin/calamares
```

Make sure `pardus-calamares-settings` depends on `pkexec`.

## Pardus build coordination

There is currently no public Pardus ISO/live-build repository. The Pardus team
must add the package names above to the live image package list and publish the
packages in the Pardus archive. The existing `pardus-xfce-live-settings`
package follows the same live-only package pattern and can be used as a
reference.

## Verification

On a live boot:

```sh
cat /home/pardus/.config/plasma-welcomerc
ls -l /home/pardus/.config/plasma-welcomerc
```

Expected when the installer desktop file is present:

```ini
[General]
LiveEnvironment=true
LiveInstaller=install-pardus
```

The file must belong to the live user (for example `pardus`), not to the
`live-config` default `user`, and its mode must be `0600`. If it is missing,
check that the hook is installed as executable and inspect the username passed
on the kernel command line:

```sh
ls -l /usr/lib/live/config/0045-pardus-plasma-welcome
grep -o 'username=[^ ]*' /proc/cmdline
```

On the installed system, the new user must not have `LiveEnvironment=true`.
`pardus-plasma-welcome-live` must not be installed:

```sh
dpkg -l pardus-plasma-welcome-live
```

The normal `plasma-welcome` command should show the Pardus intro and the
community page.
