# Flora Homebrew Tap

Install Flora with [Homebrew](https://brew.sh/):

```sh
brew tap flora-suite/flora
brew install --cask flora
```

The cask supports macOS and 64-bit x86 Linux. On macOS, launch Flora from the
Applications folder or Launchpad.

## Automated updates

Stable Flora releases automatically open a cask-update pull request. To enable this,
add a fine-grained personal access token named `HOMEBREW_TAP_TOKEN` to the
`flora-suite/flora` repository. Limit the token to the `flora-suite/homebrew-flora`
repository and grant it **Contents: Read and write** permission.
