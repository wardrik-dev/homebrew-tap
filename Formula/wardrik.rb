class Wardrik < Formula
  desc "Open-source server for running agents, with approvals and budgets"
  homepage "https://wardrik.tech"
  version "0.1.58"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.58/wardrik-0.1.58-macos-aarch64.tar.gz"
    sha256 "db5b9360a71a52c780bd7dfefd47958151f7fd60c55eaab8905246f0bbdea64e"

    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.58/wardrik-0.1.58-linux-aarch64.tar.gz"
      sha256 "5b01aceaa31c3efebb2996c5e2117136fe8f9eb9a8c002f5fcffc4de48e6c4ef"
    end
    on_intel do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.58/wardrik-0.1.58-linux-x86_64.tar.gz"
      sha256 "1f9a2ce139c5d07e28799f17bc7eaad812d38414d4209bdf6aaa7fe9b1e4ed94"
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
