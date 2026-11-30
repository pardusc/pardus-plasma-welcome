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

- Keep changes focused and small.
- Do not patch `plasma-welcome` itself; use the upstream extension points.
- Keep custom pages inside `usr/share/plasma/plasma-welcome/extra-pages/`.
- Do not add files to `/home`, and do not use maintainer scripts to write user
  configuration.
- Run the checks described in the README before opening a pull request.
- Use the existing commit style: short, lowercase, imperative subjects such as
  `add Pardus community page` or `fix live session hook`.

## Translation

User-visible QML strings use the `pardus-plasma-welcome` translation domain.
Update `po/tr.po` and make sure `msgfmt --check` passes.

## Maintainers

See [README.md](README.md#maintainers).
