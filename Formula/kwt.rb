class Kwt < Formula
  desc "Git worktree manager with a terminal dashboard and scriptable CLI"
  homepage "https://github.com/kenn-io/kwt"
  version "0.13.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/kwt/releases/download/v0.13.0/kwt_0.13.0_darwin_amd64.tar.gz"
      sha256 "c4a091826881449865f54f97071b85833082c1445cefe85dfaf9804ffbe8c635"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/kwt/releases/download/v0.13.0/kwt_0.13.0_darwin_arm64.tar.gz"
      sha256 "8d613038c3213056ff07b051d26ce014db24f85f08a6dc225276be95704d5bba"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/kwt/releases/download/v0.13.0/kwt_0.13.0_linux_amd64.tar.gz"
      sha256 "0e61cb503603864b7aead11fbd948bb1227878d592fb97462570715e4bcd8042"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/kwt/releases/download/v0.13.0/kwt_0.13.0_linux_arm64.tar.gz"
      sha256 "c2ee6ee2877e2c58247ebf906a49788963a618c9d1276677a702215c6fb65fe0"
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
