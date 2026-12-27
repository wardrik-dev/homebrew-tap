class Wardrik < Formula
  desc "Open-source server for running agents, with approvals and budgets"
  homepage "https://wardrik.tech"
  version "0.1.41"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.41/wardrik-0.1.41-macos-aarch64.tar.gz"
    sha256 "cb0ed89bf52723431cd117031a08e08aaca59e252a48fd99c43d1f95fc7264a6"

    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.41/wardrik-0.1.41-linux-aarch64.tar.gz"
      sha256 "e9bef92dec46376a78f107dd6196a68fec9060c539f5342a92ad9f6ed5b7cbb0"
    end
    on_intel do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.41/wardrik-0.1.41-linux-x86_64.tar.gz"
      sha256 "01fcd5faaa7d5306f0280b73f5cfb7681d229904f0491007d96023066e011734"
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
