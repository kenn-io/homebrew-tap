class Agentsview < Formula
  desc "Local web viewer and analytics for AI coding agent sessions"
  homepage "https://agentsview.io"
  version "0.49.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.49.0/agentsview_0.49.0_homebrew_darwin_amd64.tar.gz"
      sha256 "403866c0d0b47dd8e11818806f7e88f69f5b12d2a84c1d81fe2b6c1be7a182ad"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.49.0/agentsview_0.49.0_homebrew_darwin_arm64.tar.gz"
      sha256 "a801e9b3a39bda49300200ce3aaac8d775ae6a88a3d4548ebfdba2f8a9c650fd"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.49.0/agentsview_0.49.0_homebrew_linux_amd64.tar.gz"
      sha256 "0c63c9956fc79fe99cf9b6400712cae4f08f1f7c28410a4a4c9095728584dceb"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.49.0/agentsview_0.49.0_homebrew_linux_arm64.tar.gz"
      sha256 "863ee5f9eb54058d43f5683116f6a5cc42a787e5662dd65bafa226f99d6ecd51"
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
