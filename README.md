# Wardrik for Homebrew

Install the [Wardrik](https://wardrik.tech) daemon and its `wardrik` command on macOS or Linux:

```sh
brew install wardrik-dev/tap/wardrik
wardrik init
```

Run the daemon in the background, and start it again at login:

```sh
brew services start wardrik
```

Upgrade with `brew upgrade wardrik`.

Each stable Wardrik release updates `Formula/wardrik.rb`. See the
[install guide](https://wardrik.tech/getting-started/install/) for the other ways to install
Wardrik.
