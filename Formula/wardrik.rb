class Wardrik < Formula
  desc "Open-source server for running agents, with approvals and budgets"
  homepage "https://wardrik.tech"
  version "0.1.54"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.54/wardrik-0.1.54-macos-aarch64.tar.gz"
    sha256 "e087eae564c9fb3f238400ea3baf325cbd4682b204e6d7f8ef22f9d8f93a0932"

    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.54/wardrik-0.1.54-linux-aarch64.tar.gz"
      sha256 "1546fe7bbf6c5ddab55095f364cce949e96f342a6c45b964fe797de0aa1e4bd9"
    end
    on_intel do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.54/wardrik-0.1.54-linux-x86_64.tar.gz"
      sha256 "485798723a4afe6dcc09ff9805f0143c2dcd850377366f6362bf21c762596d3a"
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
