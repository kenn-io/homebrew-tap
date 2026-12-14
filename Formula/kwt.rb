class Kwt < Formula
  desc "Git worktree manager with a terminal dashboard and scriptable CLI"
  homepage "https://github.com/kenn-io/kwt"
  version "0.11.1"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/kwt/releases/download/v0.11.1/kwt_0.11.1_darwin_amd64.tar.gz"
      sha256 "bf4c10a5764ab93c242ff471f9be159a06a6fe435b9112b64690cb007cbf0d78"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/kwt/releases/download/v0.11.1/kwt_0.11.1_darwin_arm64.tar.gz"
      sha256 "bd007581eb23e4a91a84243508683a0a4ce23d142cdd1d2b97770243bd48a6c1"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/kwt/releases/download/v0.11.1/kwt_0.11.1_linux_amd64.tar.gz"
      sha256 "431a80b9556d85e883c050c848dec97ca35394a8e948ba39ad7d599fe7d9b0a3"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/kwt/releases/download/v0.11.1/kwt_0.11.1_linux_arm64.tar.gz"
      sha256 "3c8893c28a169aaa6fe965f7b168964ae54403e12227a86c53795c166091992c"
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
