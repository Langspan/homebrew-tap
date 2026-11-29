# LangSpan Homebrew tap

Installs [LangSpan](https://github.com/Langspan/LangSpan.dev), the `langspan`
CLI, on macOS (Apple silicon and Intel) and Linux (arm64 and x86_64).

```sh
brew install langspan/tap/langspan
langspan --version
```

`brew upgrade langspan` installs the newest release. Then run
`langspan setup` again, as the
[install guide](https://github.com/Langspan/LangSpan.dev/blob/main/docs/install.md)
says.

The formula installs the prebuilt archive from the matching
[GitHub release](https://github.com/Langspan/LangSpan.dev/releases) and
checks its SHA-256. The LangSpan release workflow writes `Formula/langspan.rb`
after each release is published, from the release's attested `SHA256SUMS`
(`scripts/homebrew-formula.sh`). Change that script, not the formula here.
Report problems in
[LangSpan's issues](https://github.com/Langspan/LangSpan.dev/issues).
