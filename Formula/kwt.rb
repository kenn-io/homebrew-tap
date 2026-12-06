class Kwt < Formula
  desc "Git worktree manager with a terminal dashboard and scriptable CLI"
  homepage "https://github.com/kenn-io/kwt"
  version "0.11.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/kwt/releases/download/v0.11.0/kwt_0.11.0_darwin_amd64.tar.gz"
      sha256 "21065166a24d69c32bfe50e2f900f6d9a719530889f0228cbbbdbf72f284675d"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/kwt/releases/download/v0.11.0/kwt_0.11.0_darwin_arm64.tar.gz"
      sha256 "83fe2d9a862b1fd23b5c61260c230f11f253d9325a30b2444eabdf075fc7bb40"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/kwt/releases/download/v0.11.0/kwt_0.11.0_linux_amd64.tar.gz"
      sha256 "430ec2e0dc357eff38de84fd91d4a0e1c27083aded0b482ec10682b020a3d665"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/kwt/releases/download/v0.11.0/kwt_0.11.0_linux_arm64.tar.gz"
      sha256 "fe845165c83d1352f3e7dd1f241f070d8f5d6c907a1b4fccbd2fa11a4bd9c53d"
    end
  end

  def install
    bin.install "kwt"
  end

  test do
    assert_match "kwt version v#{version}", shell_output("#{bin}/kwt version")

    system "git", "init", "--quiet", "--initial-branch=main", "repo"
    cd "repo" do
      system "git", "-c", "user.name=Test", "-c", "user.email=test@example.com",
             "commit", "--quiet", "--allow-empty", "--message=init"
      assert_match "Created worktree for branch 'feature'",
                   shell_output("#{bin}/kwt add -b feature --no-launch")
      assert_match "[feature]", shell_output("git worktree list")
    end
  ensure
    system bin/"kwt", "daemon", "stop"
  end
end
