class Roborev < Formula
  desc "Automatic code review daemon for git commits using AI agents"
  homepage "https://roborev.io"
  version "0.78.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/roborev/releases/download/v0.78.0/roborev_0.78.0_homebrew_darwin_amd64.tar.gz"
      sha256 "3060c38b107a6860ea8dccafbfcf1de0b435170667bab8d33d6434778803936b"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/roborev/releases/download/v0.78.0/roborev_0.78.0_homebrew_darwin_arm64.tar.gz"
      sha256 "7e8208726ef1034aaa9828652bca9f42ea7382244143ad3bfb92fdad18efc10e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/roborev/releases/download/v0.78.0/roborev_0.78.0_homebrew_linux_amd64.tar.gz"
      sha256 "cc6ebfd07eee60c11f058e68ecb2a8a4e54a95020626ac73254ce25648818224"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/roborev/releases/download/v0.78.0/roborev_0.78.0_homebrew_linux_arm64.tar.gz"
      sha256 "992f69c6c229e909e108c1d63dea69ae3963cb5bbea12b29839ed82fa0dfa4ea"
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
