# Goerwin's Homebrew tap

| App | What it does | Needs | Install |
| --- | --- | --- | --- |
| [Chatter](https://github.com/goerwin/chatter) | Quick questions to Claude, ChatGPT and local models | macOS 26, Apple silicon | `brew install --cask goerwin/tap/chatter` |
| [Flyder](https://github.com/goerwin/flyder) | Fast Markdown and text editor, with a `flyder` command | macOS 26, Apple silicon | `brew install --cask goerwin/tap/flyder` |
| [Mic Muter](https://github.com/goerwin/mic-muter) | Mutes your microphone for every app at once | macOS 14 | `brew install --cask goerwin/tap/mic-muter` |

The apps aren't notarized by Apple, so macOS blocks the first launch. Open the app once, then choose **Open Anyway** in **System Settings > Privacy & Security**.

Already have the app in `/Applications`? Add `--force` to replace it with the Homebrew one. Your settings stay.

To remove an app, run `brew uninstall --cask <name>`. Add `--zap` to also delete its settings and data.

## New releases

[`update-casks.sh`](update-casks.sh) points the casks at each app's latest GitHub release. GitHub runs it every day; to run it now, use `gh workflow run update-casks.yml`.
