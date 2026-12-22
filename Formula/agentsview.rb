class Agentsview < Formula
  desc "Local web viewer and analytics for AI coding agent sessions"
  homepage "https://agentsview.io"
  version "0.53.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.53.0/agentsview_0.53.0_homebrew_darwin_amd64.tar.gz"
      sha256 "5cef944a833caa552209365e161267bd83381585a4a33b90ae7bbf477c6a969a"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.53.0/agentsview_0.53.0_homebrew_darwin_arm64.tar.gz"
      sha256 "87545840c8a4a62abdf5907317b34f624eb86db2b1439279dc694da750806a3a"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.53.0/agentsview_0.53.0_homebrew_linux_amd64.tar.gz"
      sha256 "6d0a5eeeedb786512df85e73a958125a072c7d08a88267ffc6332639d603d1ef"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/agentsview/releases/download/v0.53.0/agentsview_0.53.0_homebrew_linux_arm64.tar.gz"
      sha256 "9dd48b975e0ac6d4d17619f7bfbef39df9ab1aac85afa341d39157e03d635212"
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
