# Margin for Homebrew

Install [Margin](https://marginbrowser.com), the fast web browser for Mac:

```sh
brew install --cask chountalas/margin/margin
```

Margin updates itself through Sparkle once it's installed, so you don't need `brew upgrade` for it.

Already installed Margin from the website? Let Homebrew take over that copy:

```sh
brew install --cask --adopt chountalas/margin/margin
```

## Releasing a new version

The download URL stays the same for every release, so the cask doesn't pin a checksum (`sha256 :no_check`, as Homebrew asks for an unversioned URL); Gatekeeper still checks that the app is notarized. After each release, set `version` to the new `sparkle:shortVersionString` in https://marginbrowser.com/download/appcast.xml, on a branch, then check it with `brew style chountalas/margin` and `brew audit --cask --online --signing chountalas/margin/margin`. Those check the tapped copy at `$(brew --repository chountalas/margin)`, so point that copy at your branch first.
