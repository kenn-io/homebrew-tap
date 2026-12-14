class Roborev < Formula
  desc "Automatic code review daemon for git commits using AI agents"
  homepage "https://roborev.io"
  version "0.79.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/roborev/releases/download/v0.79.0/roborev_0.79.0_homebrew_darwin_amd64.tar.gz"
      sha256 "d22e45a9d43edd636c87b4ef0e49f1e32f17db911b941c91a097fa0bbab910aa"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/roborev/releases/download/v0.79.0/roborev_0.79.0_homebrew_darwin_arm64.tar.gz"
      sha256 "37a18abcce940b2ce1bcfd5fbc9b54652729e94e265e185267cad29f85e30d79"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/roborev/releases/download/v0.79.0/roborev_0.79.0_homebrew_linux_amd64.tar.gz"
      sha256 "d283a6991a9a1e8caff6534204e8f4f5e2c81fc331f2044ed7c8c21f3a592e80"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/roborev/releases/download/v0.79.0/roborev_0.79.0_homebrew_linux_arm64.tar.gz"
      sha256 "18dff9add55246fc2655167f524d30b563686084bda38a849cbf9f576ce394e7"
    end
  end

  def install
    bin.install "roborev"
  end

  def caveats
    <<~EOS
      To initialize roborev in a git repository:
        cd your-repo
        roborev init

      The daemon starts automatically when needed.
      For more info: https://roborev.io/quickstart/
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/roborev version")
  end
end
