class PrManager < Formula
  desc "Personal PR tracker TUI/CLI with hooks, schedules and a daemon"
  homepage "https://ashwinbande.github.io/pr-manager/"
  license "GPL-2.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/ashwinbande/pr-manager/releases/download/v1.0.1/pr-manager-v1.0.1-darwin-arm64.tar.gz"
      sha256 "a078e3e8c6c86ad4db047dd461431d4d2842fb479335fabf1c6d873e53bb4bc5"
    end
    on_intel do
      url "https://github.com/ashwinbande/pr-manager/releases/download/v1.0.1/pr-manager-v1.0.1-darwin-amd64.tar.gz"
      sha256 "cdfe443b4ac6b8d73c2da871af2be26dccd70ed6226127da048b97f35530a4fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ashwinbande/pr-manager/releases/download/v1.0.1/pr-manager-v1.0.1-linux-arm64.tar.gz"
      sha256 "9f8cbd9d109a96fb5defa8fce9ba62e4237d5df4f5c81a23bbe11929020593f5"
    end
    on_intel do
      url "https://github.com/ashwinbande/pr-manager/releases/download/v1.0.1/pr-manager-v1.0.1-linux-amd64.tar.gz"
      sha256 "00cdfb33c55542e993097743eb0cfc3731e8c112597b605608c6fc82eda7d963"
    end
  end

  def install
    install_files = proc do
      bin.install "pr-manager", "pr-manager-daemon"
      bin.install "pr-manager-notify.app" if OS.mac?
    end
    if File.executable?("pr-manager")
      # Homebrew already cd'ed into the extracted tarball directory.
      install_files.call
    else
      stage = Dir["pr-manager-*"].select do |p|
        File.directory?(p) && File.executable?(File.join(p, "pr-manager"))
      end.first
      cd stage, &install_files
    end
  end

  def caveats
    <<~EOS
      Run `pr-manager daemon install` to start the background daemon.
      macOS notifications: pr-manager-notify.app sits beside the binary in the keg
      (#{opt_bin}). If notifications show the generic osascript icon instead, link it:
        ln -s #{opt_bin}/pr-manager-notify.app #{HOMEBREW_PREFIX}/bin/
      Allow notifications for pr-manager on first run
      (System Settings > Notifications).
    EOS
  end

  test do
    assert_match "pr-manager #{version}", shell_output("#{bin}/pr-manager --version")
    assert_match "pr-manager-daemon #{version}",
                 shell_output("#{bin}/pr-manager-daemon --version")
  end
end
