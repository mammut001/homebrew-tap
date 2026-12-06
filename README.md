# homebrew-tap

Homebrew tap for [pipishrimp](https://github.com/mammut001/pipi-shrimp-agent), the pipi-shrimp agent CLI.

```bash
brew tap mammut001/tap
brew trust mammut001/tap   # recent Homebrew refuses formulae from taps you have not trusted
brew install pipishrimp
```

The `pipishrimp` formula is updated here for each CLI release (tag `cli-vX.Y.Z` in the main repository renders
`pipishrimp.rb` with the real download URLs and checksums, attached to the release). Current version: 0.1.2
(macOS arm64 / x86_64, Linux arm64 / x86_64).
