# skrape{it} Homebrew tap

Install the **skrape 0.2.0 Developer Preview** on Apple Silicon (macOS 26)
or glibc Linux x86-64 (Ubuntu 24.04). One executable includes HTTP, domBrowser,
sessions and local MCP. No JVM or installed browser is required.

```sh
brew install skrape-it/tap/skrape
skrape capabilities --require session
printf '%s' '<main><b>€499</b></main>' | skrape extract - --css 'main b' --one
```

[Examples](https://docs.skrape.it/clistart) are installed in
`$(brew --prefix skrape)/libexec`. Keep your saved runs outside this folder.
Use `brew upgrade skrape-it/tap/skrape` to update or
`brew uninstall skrape-it/tap/skrape` to remove it. Keep the matching binary
for older runs that you need to replay.

The [release](https://github.com/skrapeit/skrape.it/releases/tag/cli-v0.2.0)
includes GitHub build attestations and a direct Linux archive. The macOS
bottle has an ad hoc signature and no Apple notarization. Keep Gatekeeper
enabled. See [verification and host requirements](https://docs.skrape.it/distribution).

## Updating the tap

Copy the verified `skrape.rb` release asset unchanged into `Formula/`.
Update the tag and expected version in the install tests. Open a pull
request here. Both runners verify the publisher, revision, formula,
installed binary, session support, DOM actions and removal.
Report CLI issues in [skrapeit/skrape.it](https://github.com/skrapeit/skrape.it/issues).
