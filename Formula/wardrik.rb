class Wardrik < Formula
  desc "Open-source server for running agents, with approvals and budgets"
  homepage "https://wardrik.tech"
  version "0.1.57"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.57/wardrik-0.1.57-macos-aarch64.tar.gz"
    sha256 "f1fa915e673eae3caf456f70215546b6b74fd9167aefba3a4d186a2e537708c1"

    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.57/wardrik-0.1.57-linux-aarch64.tar.gz"
      sha256 "220a474c8f4d27e3448440bfcef907f63d1b019c8c967114ff21e06dd430abd0"
    end
    on_intel do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.57/wardrik-0.1.57-linux-x86_64.tar.gz"
      sha256 "2c0538148ba3d14b22071af16f254c1991a0824a5d15de9308062effe81fd6a7"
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
