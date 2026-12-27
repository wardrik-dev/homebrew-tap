class Wardrik < Formula
  desc "Open-source server for running agents, with approvals and budgets"
  homepage "https://wardrik.tech"
  version "0.1.38"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.38/wardrik-0.1.38-macos-aarch64.tar.gz"
    sha256 "b79f49f6ee0553da8488242ac80ec432394bdc88cc91b02f9943122370695bcc"

    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.38/wardrik-0.1.38-linux-aarch64.tar.gz"
      sha256 "b094df64f7bb98a2ca0ee8f70c24653811331716e3baf09fa813260054b2bc36"
    end
    on_intel do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.38/wardrik-0.1.38-linux-x86_64.tar.gz"
      sha256 "8483d3fe646a167e43e5fde9e870ecac79855ef5e1851e5a3829a44b2429c6ed"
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
