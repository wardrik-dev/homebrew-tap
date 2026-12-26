class Wardrik < Formula
  desc "Open-source server for running agents, with approvals and budgets"
  homepage "https://wardrik.tech"
  version "0.1.34"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.34/wardrik-0.1.34-macos-aarch64.tar.gz"
    sha256 "1fa4157cd8c55ebdd1586fcf52fb1216b1483614e20980b06d6d703cdc36ae9f"

    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.34/wardrik-0.1.34-linux-aarch64.tar.gz"
      sha256 "1780ef7d2cc362112f9471536155a88e8b4bac366793f5675ecc3deae667c80f"
    end
    on_intel do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.34/wardrik-0.1.34-linux-x86_64.tar.gz"
      sha256 "68e41f0887478353778cac2e3d2befe8614c57e60a9b7a28800e69059b79d075"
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
