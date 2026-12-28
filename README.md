# Mr-lexus Tap

## ForkRock

[ForkRock](https://mr-lexus.github.io/ForkRock/) is a terminal Git client for reviewing changes, browsing history and committing selected files or lines across worktrees.

The formula installs a prebuilt binary for macOS 15+ or Linux on x86_64 and ARM64. ForkRock requires Git 2.45 or newer. Use Linux Homebrew inside WSL2.

The Linux 1.2.0 binaries require glibc 2.38 or newer on x86_64 and 2.39 or newer on ARM64. Both were tested on glibc 2.39. On older systems, follow the [source build instructions](https://github.com/mr-lexus/ForkRock/blob/v1.2.0/docs/user/install.md).

Install the formula or download the [release archives](https://github.com/mr-lexus/ForkRock/releases).

```sh
brew install --formula mr-lexus/tap/forkrock
forkrock --diagnose
forkrock /path/to/project
```

Check the project path before granting trust. Select a Nerd Font Mono in your terminal or enter `:icons plain` for text labels. Press `x` to select changes, `m` to switch between private selection and the Git index, or `c` to review a commit.

Press `2` to browse commits, changed files and patches. Use `F5` to fetch, `F6` to manage branches and `F7` to compare with a base branch. Open `F4` to synchronize or resolve an ongoing conflict. See the [interface guide](https://github.com/mr-lexus/ForkRock/blob/v1.2.0/docs/user/interface.md) for examples.

Run `brew update` and `brew upgrade mr-lexus/tap/forkrock` to upgrade. Finish active bisect sessions before uninstalling with `brew uninstall mr-lexus/tap/forkrock`. Homebrew leaves your repositories and ForkRock profile in place.

### ForkRock beta for Apple Silicon

The [1.3.0-beta.1 preview](https://github.com/mr-lexus/ForkRock/releases/tag/v1.3.0-beta.1) runs on Apple Silicon with macOS 15 or later. You can install it alongside stable.

```sh
brew install --formula mr-lexus/tap/forkrock-beta
forkrock-beta --diagnose
forkrock-beta /path/to/project
```

Run `brew update` first if you already use this tap. Use `brew upgrade mr-lexus/tap/forkrock-beta` to update or `brew uninstall mr-lexus/tap/forkrock-beta` to remove the preview.

The beta keeps projects, preferences and drafts in `~/Library/Application Support/forkrock-beta`. An explicit `FORKROCK_STATE_DIR` takes precedence. Keep separate profiles because stable 1.2.0 can discard saved trust when writing its project list. ChatGPT sign-in is shared.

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
