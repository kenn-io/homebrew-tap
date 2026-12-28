class Kwt < Formula
  desc "Git worktree manager with a terminal dashboard and scriptable CLI"
  homepage "https://github.com/kenn-io/kwt"
  version "0.12.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/kwt/releases/download/v0.12.0/kwt_0.12.0_darwin_amd64.tar.gz"
      sha256 "2feda0032ef0051473d0bd3d0bfcf4cbe174fabaf7683d7c8c790473637ec223"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/kwt/releases/download/v0.12.0/kwt_0.12.0_darwin_arm64.tar.gz"
      sha256 "c1b1ef7b4d33a547fa37859433a1480e6f5b7614781ab96c2fbf5c43f55e3b50"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/kwt/releases/download/v0.12.0/kwt_0.12.0_linux_amd64.tar.gz"
      sha256 "8b69db642308cb76e4d1bed81eff7157a87506811b31c179d1e66d1303169721"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/kwt/releases/download/v0.12.0/kwt_0.12.0_linux_arm64.tar.gz"
      sha256 "75c7a446444b9ac65203af80035e20aa9b880a1783616893fc138f81cea47be1"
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
