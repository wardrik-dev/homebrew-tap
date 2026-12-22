class Wardrik < Formula
  desc "Runtime for AI agents that keep working, with approvals and budgets"
  homepage "https://wardrik.tech"
  version "0.1.19"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.19/wardrik-0.1.19-macos-aarch64.tar.gz"
    sha256 "c1d3b3e700b32a6c41a5e85d927de02c1d25994f12530f474694a219c3bf677a"

    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.19/wardrik-0.1.19-linux-aarch64.tar.gz"
      sha256 "d800d6aab339122c4e664f4c7dac8c078e34fca7037920e3d5972de2857bda8d"
    end
    on_intel do
      url "https://github.com/wardrik-dev/wardrik/releases/download/wardrik_daemon-v0.1.19/wardrik-0.1.19-linux-x86_64.tar.gz"
      sha256 "bc96463a2ac15ec43fdd9db4e3c1ae0fe8c6142f136740eb4759b747027f8f14"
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
