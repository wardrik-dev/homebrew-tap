class Wardrik < Formula
  desc "Open-source server for running agents, with approvals and budgets"
  homepage "https://wardrik.tech"
  version "0.1.36"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.36/wardrik-0.1.36-macos-aarch64.tar.gz"
    sha256 "0adec8a15d652675f75a9fe0886cc9b80d3959c9828baefe6f507793b56d8f69"

    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.36/wardrik-0.1.36-linux-aarch64.tar.gz"
      sha256 "772ad9e017772d9bfccf99c54c14fd18e88b10fb6ef7dab02c4a4c8278d54eff"
    end
    on_intel do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.36/wardrik-0.1.36-linux-x86_64.tar.gz"
      sha256 "32a75da3ed1d7c882a513811b4a5381cd64bb0f8252d43bbd3b5e39266cd9bc5"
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
