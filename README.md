# LangSpan Homebrew tap

**Keep your AI coding tools. Get them working together.**

[LangSpan](https://github.com/Langspan/LangSpan.dev) tells your coding agents what the others are changing, and puts finished work on your main branch once it passes your tests. It works with Claude Code, Codex, Grok Build and Antigravity.

This tap installs the `langspan` CLI on macOS (Apple silicon and Intel) and Linux (arm64 and x86_64).

```sh
brew install langspan/tap/langspan
langspan --version
```

Then run `langspan setup`. If Homebrew refuses to load the formula from an
untrusted tap, run `brew trust --formula langspan/tap/langspan` and install
again.

`brew upgrade langspan` installs the newest release. Then run
`langspan doctor`: it names a coordinator still running the earlier build and
the command that restarts it. The
[install guide](https://github.com/Langspan/LangSpan.dev/blob/main/docs/install.md#use-homebrew)
has the rest.

The formula installs the prebuilt archive from the matching
[GitHub release](https://github.com/Langspan/LangSpan.dev/releases) and
checks its SHA-256. The LangSpan release workflow writes `Formula/langspan.rb`
after each release is published, from the release's attested `SHA256SUMS`
(`scripts/homebrew-formula.sh`). Change that script, not the formula here.
Report problems in
[LangSpan's issues](https://github.com/Langspan/LangSpan.dev/issues).
