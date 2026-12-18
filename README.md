# HellBeast for Homebrew

Install [HellBeast](https://github.com/david1011pro/HellBeast) on macOS or Linux.

```sh
brew install david1011pro/tap/hellbeast
```

This tap uses the upstream SHA-256 verified release with its TypeScript parser included. Homebrew supplies Node.js and Git. No npm command, registry account or hook setup is needed to run `hellbeast demo`.

For optional automatic reviews, run `hellbeast install codex` or `hellbeast install claude`, review the hooks in your client and start a fresh session.

Upgrade with `brew upgrade david1011pro/tap/hellbeast`. If you enabled hooks, remove them first with `hellbeast uninstall codex` or `hellbeast uninstall claude` before running `brew uninstall hellbeast`.

[Review the formula](Formula/hellbeast.rb) · [User guide](https://github.com/david1011pro/HellBeast/blob/main/docs/guide.md)
