class Kwt < Formula
  desc "Git worktree manager with a terminal dashboard and scriptable CLI"
  homepage "https://github.com/kenn-io/kwt"
  version "0.10.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/kwt/releases/download/v0.10.0/kwt_0.10.0_darwin_amd64.tar.gz"
      sha256 "b778a3a57bd60351e507e96bdfab7c1acd0cf70eb60ee895d829a0f5a6204b13"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/kwt/releases/download/v0.10.0/kwt_0.10.0_darwin_arm64.tar.gz"
      sha256 "31f619f34926886fd6f62fa67eedd0982e4ab585ac4ea90d8e68d1ffc49913d7"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/kwt/releases/download/v0.10.0/kwt_0.10.0_linux_amd64.tar.gz"
      sha256 "944c5cc6d83ea2dec2212b83f8caaeec01a22caa79084f37f0c50e93b51da97e"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/kwt/releases/download/v0.10.0/kwt_0.10.0_linux_arm64.tar.gz"
      sha256 "322c94230b81aa6b750b6be91ff28ae08d5cad4786a5b858825430dd6d4822f0"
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
