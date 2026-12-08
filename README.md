# homebrew-easycli

Homebrew tap for [EasyCLI](https://github.com/azoulaynoam/EasyCLI).

```bash
brew tap azoulaynoam/easycli
brew install easycli
easycli install --plugin "$(brew --prefix)/share/easycli/easycli.zsh"
```

Restart zsh or `source ~/.zshrc`.

The formula installs a `cli-autocomplete` symlink for anyone who followed the v1.0.0 docs.