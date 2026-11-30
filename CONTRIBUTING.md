# Contributing to pardus-plasma-welcome

Thank you for helping with the Pardus KDE community edition.

## Ways to help

- Test new builds and report problems.
- Report reproducible bugs on the issue tracker.
- Improve the Turkish and English texts.
- Test the live ISO and the installed system.
- Review QML pages and packaging.
- Send pull requests for fixes and improvements.

## Pull requests

- Target the `master` branch.
- Keep changes focused and small.
- Do not patch `plasma-welcome` itself; use the upstream extension points.
- Keep custom pages inside `usr/share/plasma/plasma-welcome/extra-pages/`.
- Do not add files to `/home`, and do not use maintainer scripts to write user
  configuration.
- Update `po/tr.po` when you add or change user-visible strings.
- Include a screenshot or a short description when changing the QML page.
- Do not bump the package version or edit `debian/changelog` unless the change
  is a release preparation pull request.
- Maintainers sign their commits with GPG. Contributor commits are welcome with
  or without a signature.
- Use the existing commit style: short, lowercase, imperative subjects such as
  `add Pardus community page` or `fix live session hook`.

## Checks

Run these before opening a pull request:

```sh
msgfmt --check po/tr.po
dpkg-buildpackage -us -uc -b
lintian ../*.deb
```

For the QML page:

```sh
plasma-welcome --pages 01-PardusCommunity.qml
```

For the live page, use a temporary configuration file as described in
[docs/INTEGRATION.md](docs/INTEGRATION.md). A real live-ISO test is required
before release.

## Translation

User-visible QML strings use the `pardus-plasma-welcome` translation domain.
Update `po/tr.po` and make sure `msgfmt --check` passes.

## Maintainers

Maintainer information is managed at the organization level.
