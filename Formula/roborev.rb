class Roborev < Formula
  desc "Automatic code review daemon for git commits using AI agents"
  homepage "https://roborev.io"
  version "0.77.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/roborev/releases/download/v0.77.0/roborev_0.77.0_homebrew_darwin_amd64.tar.gz"
      sha256 "e092d0e5f93d1554d6263895b5e11bcf063e926263a79072f5e083736019c6d2"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/roborev/releases/download/v0.77.0/roborev_0.77.0_homebrew_darwin_arm64.tar.gz"
      sha256 "5e4555222fe5e21ea02530b55e45fa87efa9734fd353c5d45955da11142f3fc1"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/roborev/releases/download/v0.77.0/roborev_0.77.0_homebrew_linux_amd64.tar.gz"
      sha256 "87ebbd6d6557793c4cb2743d5db0004916b97625c191f06ff9af37a8d5d6e20e"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/roborev/releases/download/v0.77.0/roborev_0.77.0_homebrew_linux_arm64.tar.gz"
      sha256 "e9bf0168b459cb148b5ac8954fd6db823c64d01a20a7d3486cfc6b7a5b5d21f3"
    end
  end

  def install
    bin.install "roborev"
  end

  def caveats
    <<~EOS
      To initialize roborev in a git repository:
        cd your-repo
        roborev init

      The daemon starts automatically when needed.
      For more info: https://roborev.io/quickstart/
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/roborev version")
  end
end
