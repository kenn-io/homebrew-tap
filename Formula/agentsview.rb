class Agentsview < Formula
  desc "Local web viewer and analytics for AI coding agent sessions"
  homepage "https://agentsview.io"
  version "0.50.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.50.0/agentsview_0.50.0_homebrew_darwin_amd64.tar.gz"
      sha256 "50396ed64ee04287c29ff38bcb8d40649a8ad8525d9604cceea9cf90cf90a1c0"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.50.0/agentsview_0.50.0_homebrew_darwin_arm64.tar.gz"
      sha256 "b04f95836a1f8dc1d94555c2b690c52cc9288404c6b3e669364d22b79ecf5399"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.50.0/agentsview_0.50.0_homebrew_linux_amd64.tar.gz"
      sha256 "1ba4d0a170a02d0115f145863dad564f3c3930628c832ce16ef32830b1eed9fe"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.50.0/agentsview_0.50.0_homebrew_linux_arm64.tar.gz"
      sha256 "4da0d6bb067221db81fc3aedc391507f5ced7eccd15e9485b8e72eedaab5e50d"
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
