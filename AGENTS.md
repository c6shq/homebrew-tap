# c6svault tap agent guidance

- Treat every tracked file and release asset as public.
- Mirror only reviewed, checksummed release artifacts; never publish private source,
  credentials, configuration, workflow artifacts, or unreleased builds.
- The CLI is the Formula `c6s`. The Mac app is the Cask `c6s-app`, updated only for a signed
  and notarized release. `formula_renames.json` and `cask_renames.json` move copies that
  were installed as `c6s-cli` and `c6s`: keep them.
- Use immutable versioned URLs and exact SHA-256 checksums.
- Run `brew style` and strict online `brew audit` for changed metadata. Follow
  [Mac app releases](#mac-app-releases): an unchanged native Cask
  version/checksum-only update can use exact original native qualification and
  local audit; changed installation behavior requires actual affected install/test.
- Commit with `{type}: {imperative message}`.
- The release workflow of `c6svault/cli` pushes the new `Formula/c6s.rb` to a
  `cli-release/` branch. [cli-release.yml](.github/workflows/cli-release.yml) checks it,
  opens a pull request and merges it. Don't push other work to such a branch.
  Keep that file's name and its `url` and `sha256` layout. The release and verification
  rules of the CLI are in
  [docs/RELEASE.md](https://github.com/c6svault/cli/blob/main/docs/RELEASE.md).
- Never delete a release here: installed versions and install scripts point to them.

## Mac app releases

Tap syntax is checked on every push and pull request. Run the manual macOS package
workflow when installation behavior, package structure, platform or channel changes,
not for a new version alone.

For an existing native Cask whose **only packaging changes are version and
checksum**, equivalent local release evidence is sufficient when all of the
following are recorded for that exact revision:

- The original same-version native artifact is qualified: exact reviewed source,
  native build/hardening, signed universal executable, Apple notarization, staple
  and Gatekeeper, and its exact application layout. Private/public immutable
  readback and checksums must match the same original ZIP.
- The Cask diff preserves URL template, application path, supported OS, installer,
  uninstall and other behavior. `brew style` and `brew audit --cask --strict
  --online` pass on that exact Cask and immutable versioned archive. An isolated
  reviewed tap with task-local trust configuration is acceptable; do not disable
  trust checks or change the owner's installed app merely to repeat qualification.
- Ordinary tap syntax CI passes. Record the actual local and original release
  receipts, and distinguish an unassigned/cancelled hosted job from a successful
  job. If any required evidence is unavailable, hold rather than treating a skip
  as success.

This is not an exception to native signing/notarization, archive integrity or
immutable publication. It does not imply installation on any existing owner's
account/device; an actual install/upgrade is needed for changed installer or
package behavior, using an isolated eligible test environment. The stable Cask,
CLI Formulae and beta channel remain independently qualified release surfaces.
