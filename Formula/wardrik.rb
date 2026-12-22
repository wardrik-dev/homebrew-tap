class Wardrik < Formula
  desc "Runtime for AI agents that keep working, with approvals and budgets"
  homepage "https://wardrik.tech"
  version "0.1.18"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.18/wardrik-0.1.18-macos-aarch64.tar.gz"
    sha256 "685a528b256282aed5b3110ff7f2f82c99b7fea4ab9b4f4250b7dfc0aa76fab8"

    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.18/wardrik-0.1.18-linux-aarch64.tar.gz"
      sha256 "d8643ac594769b22d5ca563eb37078ee668bf26a92dc7bb8e60142c980cf7c88"
    end
    on_intel do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.18/wardrik-0.1.18-linux-x86_64.tar.gz"
      sha256 "673c83519f33f78a2569b0ab825b7aee1f50c98d24106b74c2b6e553a48d6e82"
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
