class Wardrik < Formula
  desc "Runtime for AI agents that keep working, with approvals and budgets"
  homepage "https://wardrik.tech"
  version "0.1.29"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.29/wardrik-0.1.29-macos-aarch64.tar.gz"
    sha256 "fa698ecc2b299d898efe43a6dc5e29290d226b642ee77eaa17aef7f63019b314"

    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.29/wardrik-0.1.29-linux-aarch64.tar.gz"
      sha256 "97db01ad3f530127f424db1ded9fe25cadfdb5df989c5b74bb75b7e853242357"
    end
    on_intel do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.29/wardrik-0.1.29-linux-x86_64.tar.gz"
      sha256 "8e4b561d8b327402510290c091bdaa6033ac844bdc9da1871bf86dc00ab5ed3b"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/wardrik", libexec/"bin/rik"
  end

  def caveats
    <<~EOS
      Set Wardrik up, with a model and its key, and start the daemon:
        wardrik init

      To run the daemon as a service that starts again at login instead:
        wardrik stop
        brew services start wardrik
    EOS
  end

  service do
    run [opt_bin/"wardrik", "serve"]
    keep_alive crashed: true
    environment_variables PATH: std_service_path_env
    log_path var/"log/wardrik.log"
    error_log_path var/"log/wardrik.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wardrik version")
  end
end
