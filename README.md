# Wardrik for Homebrew

Install the [Wardrik](https://wardrik.tech) daemon and its `wardrik` command on macOS or Linux:

```sh
brew install wardrik-dev/tap/wardrik
wardrik init
```

`wardrik init` asks for a model and its key, and starts the daemon. To run the daemon as a service
that starts again at login, stop it and start the service:

```sh
wardrik stop
brew services start wardrik
```

Upgrade with `brew upgrade wardrik`.

Each stable Wardrik release updates `Formula/wardrik.rb`. See the
[install guide](https://wardrik.tech/getting-started/install/) for the other ways to install
Wardrik.
