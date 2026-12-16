class Wardrik < Formula
  desc "Runtime for AI agents that keep working, with approvals and budgets"
  homepage "https://wardrik.tech"
  version "0.1.4"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.4/wardrik-0.1.4-macos-aarch64.tar.gz"
    sha256 "3c4de8db4ab47c2199afe283e4a7715b51ce879bdaa6516d59756b6700c57720"

    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.4/wardrik-0.1.4-linux-aarch64.tar.gz"
      sha256 "4dee9f8a66803e1c38b5fab5f1145c08f948f36b5afc455b5318afaed57cb7bd"
    end
    on_intel do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.4/wardrik-0.1.4-linux-x86_64.tar.gz"
      sha256 "a8b1fe231545fdf55edd83379231f8360ef7f10b0cb7bae45af90e40bc50ceac"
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
