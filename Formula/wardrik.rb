class Wardrik < Formula
  desc "Runtime for AI agents that keep working, with approvals and budgets"
  homepage "https://wardrik.tech"
  version "0.1.5"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.5/wardrik-0.1.5-macos-aarch64.tar.gz"
    sha256 "abd3b30099576ac382608070f6ad23db994b76c4e905f20d0ddd1ee630e08eb0"

    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.5/wardrik-0.1.5-linux-aarch64.tar.gz"
      sha256 "bbba723a03e311bcedbcb953b9ae55fdfe5865bba5e82386f38a2f5f7bf0cac3"
    end
    on_intel do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.5/wardrik-0.1.5-linux-x86_64.tar.gz"
      sha256 "17ea78c616d1a5e16b725c627ed54da6e1b78ac19acb49a5ac8675b6f6b24eee"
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
