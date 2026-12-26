# Homebrew tap

Install [Vela](https://github.com/choyshaowei/vela), a native system monitor for the macOS menu bar:

```sh
brew install --cask choyshaowei/tap/vela
```

Vela needs macOS 26 or later on a Mac with Apple silicon. It isn't notarized by Apple yet, so macOS blocks it the first time.
The [installation guide](https://github.com/choyshaowei/vela/blob/main/docs/INSTALL.md#3-open-it-the-first-time) shows how to
allow it.

New releases appear here within a few hours. To update, run:

```sh
brew update
brew upgrade --cask choyshaowei/tap/vela
```

Report problems in the [Vela repository](https://github.com/choyshaowei/vela/issues).
