# c6shq tap agent guidance

- Treat every tracked file and release asset as public.
- Mirror only reviewed, checksummed release artifacts; never publish private source,
  credentials, configuration, workflow artifacts, or unreleased builds.
- Keep the CLI as a Formula. Add the `cerberus` Cask only for a signed and notarized
  native `.app` release.
- Use immutable versioned URLs and exact SHA-256 checksums.
- Run `brew style` and strict online `brew audit` for changed metadata. Follow the
  [release evidence rules](README.md#development): an unchanged native Cask
  version/checksum-only update can use exact original native qualification and
  local audit; changed installation behavior requires actual affected install/test.
- Commit with `{type}: {imperative message}`.
