# c6s Homebrew tap

Homebrew packages of [c6s](https://c6svault.com), a password manager that lets agents use
a secret without seeing it. c6s is in beta.

## Install

| | Command | Needs |
| --- | --- | --- |
| Command line | `brew install c6svault/tap/c6s` | Apple silicon, macOS 14 |
| Mac app | `brew install --cask c6svault/tap/c6s-app` | macOS 14 |

Create your account on an iPhone first. The iPhone app is a beta that you install from a
TestFlight invitation mail. It approves the command line tool and the Mac app.

Update with `brew upgrade c6s` and `brew upgrade --cask c6s-app`. Remove with
`brew uninstall c6s` and `brew uninstall --cask c6s-app`.

### Installed before 2 January 2027?

The command line tool was called `c6s-cli` and the Mac app `c6s`. Move your copy to the new
name once, or it gets no more updates:

```sh
brew update
brew trust c6svault/tap
brew migrate c6s-cli      # command line tool
brew migrate --cask c6s   # Mac app
```

To install without Homebrew or on Ubuntu, see the
[command line tool](https://github.com/c6svault/cli#install).

## Older packages

`c6s-beta` and `c6s@beta` are old test versions that run beside the normal ones. They don't
get updates now.

The Mac app's [releases](https://github.com/c6svault/homebrew-tap/releases) are in this
repository, next to old releases of the command line tool. New versions of the tool, from
v0.19.1, are released in [c6svault/cli](https://github.com/c6svault/cli/releases).

## Help

Ask or report a bug in
[feedback](https://github.com/c6svault/feedback/issues/new/choose). Report a vulnerability
privately as described in the
[security policy](https://github.com/c6svault/.github/blob/main/SECURITY.md).

## License

[MIT](LICENSE) for the files in this repository. The programs they install have their own
licenses: see [NOTICE](NOTICE).
