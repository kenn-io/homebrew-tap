class Agentsview < Formula
  desc "Local web viewer and analytics for AI coding agent sessions"
  homepage "https://agentsview.io"
  version "0.51.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.51.0/agentsview_0.51.0_homebrew_darwin_amd64.tar.gz"
      sha256 "66b00eade841fc2383a43ef8d0e712cde57bac03da18594217e885cdd3ebd402"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.51.0/agentsview_0.51.0_homebrew_darwin_arm64.tar.gz"
      sha256 "bfbe4f44b8eca3a2edf7da2339480882f9b24ab9463a1913db71832f8b887622"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.51.0/agentsview_0.51.0_homebrew_linux_amd64.tar.gz"
      sha256 "f9077b5a54e3352e5109de421f4afa9368845f28a6e00fdf260f10968a42b80c"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.51.0/agentsview_0.51.0_homebrew_linux_arm64.tar.gz"
      sha256 "8cecd947bed8568c6805d8e226c5a079a1f75d7a60c9561b7c1a879238ddaeef"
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
