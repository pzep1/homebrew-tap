# Homebrew tap

```sh
brew install pzep1/tap/boxcrane
```

[boxcrane](https://github.com/pzep1/boxcrane) is a terminal app for Apple containers, with working Compose and throwaway Linux VMs for coding agents. It was called lazycontainer until version 0.7.0. To move over from that:

```sh
brew update
brew trust --formula pzep1/tap/boxcrane
brew migrate lazycontainer
brew upgrade boxcrane
```

The formula is written by boxcrane's release workflow. Change it there.
