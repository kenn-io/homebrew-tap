class Agentsview < Formula
  desc "Local web viewer and analytics for AI coding agent sessions"
  homepage "https://agentsview.io"
  version "0.49.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.49.1/agentsview_0.49.1_homebrew_darwin_amd64.tar.gz"
      sha256 "3438d742be37cbf1d599517ada2e3a7d9bb5f421add28ca45b2ad4e4d457d2a9"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.49.1/agentsview_0.49.1_homebrew_darwin_arm64.tar.gz"
      sha256 "b27589588c698dfaad857281b625ecc6ba22f135b782fb9d3a6cf4b56fb1135d"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.49.1/agentsview_0.49.1_homebrew_linux_amd64.tar.gz"
      sha256 "833e43069bc390394dc1a5da79b28f18f1a4a3e01895df88c45c4d62f60bb61d"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.49.1/agentsview_0.49.1_homebrew_linux_arm64.tar.gz"
      sha256 "8ab7f810213ff44380a16fd5c20455ca75001c9197c3b059aeceed3d95e8bbd5"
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
