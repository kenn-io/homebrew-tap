class Roborev < Formula
  desc "Automatic code review daemon for git commits using AI agents"
  homepage "https://roborev.io"
  version "0.80.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/roborev/releases/download/v0.80.0/roborev_0.80.0_homebrew_darwin_amd64.tar.gz"
      sha256 "d44bb64fe976577321f895a41a802ff5dbe0cc57dbe804f9c4554d63949e7f59"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/roborev/releases/download/v0.80.0/roborev_0.80.0_homebrew_darwin_arm64.tar.gz"
      sha256 "195b6b37bbe72bed08dc334885fed32ccfd3d6815a6345d85380221e88aa89df"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/roborev/releases/download/v0.80.0/roborev_0.80.0_homebrew_linux_amd64.tar.gz"
      sha256 "07e585ec2c940b099ed6c6fd5d563c897db4e45198d3b361fb78471297a7f93e"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/roborev/releases/download/v0.80.0/roborev_0.80.0_homebrew_linux_arm64.tar.gz"
      sha256 "1960adccc2f8128c79232d051580a5379209aaa7caf795ec6d8f75062590e047"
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
