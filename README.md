# Mr-lexus Tap

## ForkRock

[ForkRock](https://mr-lexus.github.io/ForkRock/) is a terminal Git client for reviewing changes, browsing history and committing selected files or lines across worktrees.

The formula installs a prebuilt binary for macOS 15+ or Linux on x86_64 and ARM64. ForkRock requires Git 2.45 or newer. Use Linux Homebrew inside WSL2.

The Linux 1.3.0 binaries require glibc 2.39 or newer on both architectures. On older systems, follow the [source build instructions](https://github.com/mr-lexus/ForkRock/blob/main/docs/en/install.md#build-from-source).

Install the formula or download the [release archives](https://github.com/mr-lexus/ForkRock/releases).

```sh
brew install --formula mr-lexus/tap/forkrock
forkrock --diagnose
forkrock /path/to/project
```

Check the project path before granting trust. Select a Nerd Font Mono in your terminal or enter `:icons plain` for text labels. Press `x` to select changes, `m` to switch between private selection and the Git index, or `c` to review a commit.

Press `2` to browse commits, changed files and patches. Use `F3` to switch branches, `F5` to fetch, `F6` to manage branches and `F7` to compare with a base branch. Open `F4` to synchronize or resolve an ongoing conflict. See the [interface guide](https://github.com/mr-lexus/ForkRock/blob/main/docs/en/interface.md) for examples.

Run `brew update` and `brew upgrade mr-lexus/tap/forkrock` to upgrade. Finish active bisect sessions before uninstalling with `brew uninstall mr-lexus/tap/forkrock`. Homebrew leaves your repositories and ForkRock profile in place.

### ForkRock beta for Apple Silicon

On Apple Silicon with macOS 15 or later, install `forkrock-beta` alongside `forkrock` for a second profile. Starting with [1.3.0](https://github.com/mr-lexus/ForkRock/releases/tag/v1.3.0), both commands use the same verified release archive. The [sync workflow](.github/workflows/sync-forkrock.yml) checks for new stable releases every six hours and updates both formulae together.

```sh
brew install --formula mr-lexus/tap/forkrock-beta
forkrock-beta --diagnose
forkrock-beta /path/to/project
```

Run `brew update` first if you already use this tap. Use `brew upgrade mr-lexus/tap/forkrock-beta` to update or `brew uninstall mr-lexus/tap/forkrock-beta` to remove only the beta command.

The beta keeps projects, preferences and drafts in `~/Library/Application Support/forkrock-beta`. Stable keeps them in `~/Library/Application Support/forkrock`. An explicit `FORKROCK_STATE_DIR` takes precedence for either command. ChatGPT sign-in is shared.

## Harnesscope on macOS with a pinned Xcode version

Install the prebuilt binary cask; no local compilation or Xcode update is needed:

```sh
brew update
brew install --cask mr-lexus/tap/harnesscope
harnesscope --version
harnesscope server start
harnesscope ui
```

The cask selects Apple Silicon/Intel and verifies the release checksum. It does
not change developer-tool settings or disable macOS execution/trust checks.
`server start` is manual background startup; this cask does not set up login startup.
`brew services` manages the formula only.

If the formula is already installed, first back up telemetry, stop its service
with `brew services stop mr-lexus/tap/harnesscope` (and stop a manually started
collector with `harnesscope server stop`), then run
`brew unlink mr-lexus/tap/harnesscope` before installing the cask. Unlinking keeps
the formula and user data. Do not run both collectors against one database/port.
The cask deliberately does not delete telemetry when uninstalled.

For cask upgrades, stop the collector, run
`brew upgrade --cask mr-lexus/tap/harnesscope`, then start it again with the same
database-path settings. The published version is **0.2.3**; unpublished development
features are not included. Do not downgrade a newer development installation.

See [the project's installation guide](https://github.com/mr-lexus/harnesscope/blob/codex/retrospective-evidence/docs/HOMEBREW.md).

## How do I install these formulae?

`brew install --formula mr-lexus/tap/<formula>`

Or `brew tap mr-lexus/tap` and then `brew install <formula>`.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "mr-lexus/tap"
brew "<formula>"
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
