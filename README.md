# homebrew-tap

Homebrew tap for [pipishrimp](https://github.com/mammut001/pipi-shrimp-agent), the pipi-shrimp agent CLI.

```bash
brew tap mammut001/tap
brew install pipishrimp
```

The `pipishrimp` formula is added here by each CLI release (tag `cli-vX.Y.Z` in the main repository renders
`pipishrimp.rb` with the real download URLs and checksums). Until the first release is published,
`Formula/` is empty and `brew install pipishrimp` will report that no formula was found.
