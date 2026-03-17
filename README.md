# homebrew-tap

Homebrew tap for `corvaglia-io` CLI tools.

## Install

```bash
brew install corvaglia-io/tap/clockodo-cli
```

## Releasing `clockodo-cli`

The application repo is:

```text
https://github.com/corvaglia-io/clockodo-cli
```

The formula in this repo points to a GitHub release asset from that repository.

For each new release:

1. In `clockodo-cli`, bump the version and push the app changes.
2. In `clockodo-cli`, create the release tarball:

```bash
bash scripts/pack-release.sh
```

3. Create a matching GitHub release such as `v0.1.1` and upload `clockodo-cli-0.1.1.tgz`.
4. Regenerate the formula from the app repo:

```bash
node scripts/generate-homebrew-formula.mjs \
  --sha256 YOUR_SHA256 \
  --out /path/to/homebrew-tap/Formula/clockodo-cli.rb
```

5. Commit and push this tap repo.
6. Verify with:

```bash
brew update
brew reinstall corvaglia-io/tap/clockodo-cli
clockodo --help
```

## Formula Location

The `clockodo-cli` formula lives at:

```text
Formula/clockodo-cli.rb
```
