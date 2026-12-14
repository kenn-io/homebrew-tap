class Agentsview < Formula
  desc "Local web viewer and analytics for AI coding agent sessions"
  homepage "https://agentsview.io"
  version "0.52.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.52.0/agentsview_0.52.0_homebrew_darwin_amd64.tar.gz"
      sha256 "751d61d53bbc110c69c5a74b5fd97755fee1bd61af7d1ff3552a5f2f5bf8d2d8"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.52.0/agentsview_0.52.0_homebrew_darwin_arm64.tar.gz"
      sha256 "f36a4dc88be990d9e1df1d9ffdf187a0ceadf8cbd7f3fdb710f1b63835010442"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.52.0/agentsview_0.52.0_homebrew_linux_amd64.tar.gz"
      sha256 "ddcba6b9e6b102b7ae751ecbdcecc8f4e9aaa816198a8492a122df216740df36"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.52.0/agentsview_0.52.0_homebrew_linux_arm64.tar.gz"
      sha256 "e7e06f0a30d0bc9a36a1b2aa40f2669df9a67e2c44e85666a0ecc8205557a5ed"
    end
  end

  def install
    bin.install "agentsview"
  end

  def caveats
    <<~EOS
      To start the local web UI:
        agentsview serve

      To print token usage summaries:
        agentsview usage daily
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentsview version")
  end
end
