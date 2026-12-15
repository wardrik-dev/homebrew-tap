class Wardrik < Formula
  desc "Runtime for AI agents that keep working, with approvals and budgets"
  homepage "https://wardrik.tech"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.0/wardrik-0.1.0-macos-aarch64.tar.gz"
      sha256 "c5ec4e3a371f7c89a98226fb74e510be4a8e035473d0fe8428ad8c0c22dc062a"
    end
    on_intel do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.0/wardrik-0.1.0-macos-x86_64.tar.gz"
      sha256 "36c793c5c34aca980fa58e58a5cc991b01d569682922555e7152fe80b19414c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.0/wardrik-0.1.0-linux-aarch64.tar.gz"
      sha256 "f448b23cf590bc94b316595d398a0b03c60f416177e51ecd0e6242252dee9d56"
    end
    on_intel do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.0/wardrik-0.1.0-linux-x86_64.tar.gz"
      sha256 "1206192cdf63dd9dcf0bf23cc804859ed004faf1952e6f6af1855ae4108474eb"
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
