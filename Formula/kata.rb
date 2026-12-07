class Kata < Formula
  desc "Git-native issue tracking for agentic development"
  homepage "https://katatracker.com"
  version "0.25.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/kata/releases/download/v0.25.0/kata_0.25.0_homebrew_darwin_amd64.tar.gz"
      sha256 "1c77b05625e735acf808ed64ae5f34f909efb361157c1bc6223f09feec441c1e"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/kata/releases/download/v0.25.0/kata_0.25.0_homebrew_darwin_arm64.tar.gz"
      sha256 "c3c56d823911148cf4ddd7d781466549e533907fc8d7ceb9fcfc8b5b6a4b06ea"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/kata/releases/download/v0.25.0/kata_0.25.0_homebrew_linux_amd64.tar.gz"
      sha256 "2de44595186784ffaa5df145c336cff0ecec4567ec9bfd81ef769f2686fc4363"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/kata/releases/download/v0.25.0/kata_0.25.0_homebrew_linux_arm64.tar.gz"
      sha256 "aed19aa7d158f147efb5b8b85e8240befe0120c871cc8e1e239894ad423e63a8"
    end
  end

  def install
    bin.install "kata"
  end

  test do
    info = shell_output("#{bin}/kata version --json")
    assert_match %Q("version":"v#{version}"), info
    assert_match '"distribution":"homebrew"', info
    system bin/"kata", "_web-assets-check"
    assert_match "brew upgrade kata", shell_output("#{bin}/kata update --yes 2>&1", 2)
  end
end
