# Third-party notices

This image redistributes and configures third-party software. Review the
licenses before redistributing the image outside your organisation.

## OpenCode

- Project: https://github.com/anomalyco/opencode
- npm package: `opencode-ai`
- Version: pinned by the `OPENCODE_VERSION` build argument (default `1.17.18`)
- License: see the upstream repository and the installed package.

## REA — Reverse Engineer Anything

- Project: https://github.com/morluto/rea
- npm package: `rea-agents`
- Version: pinned by the `REA_VERSION` build argument (default `6.10.1`)
- License: MIT. A copy is included at `licenses/rea-LICENSE`.
- The preinstalled skill in `skill/reverse-engineer-anything` is vendored from
  the same tagged release. It is installed to
  `/opt/opencode/skills/reverse-engineer-anything` in the image and registered
  through `skills.paths`.

## Chromium and Debian packages

Chromium and the OS packages are installed from Debian bookworm repositories.
Their licenses are available under `/usr/share/doc/*/copyright` in the image.

## Node.js, Python, pnpm

Node.js, Python, and pnpm are distributed under their respective upstream
licenses.
