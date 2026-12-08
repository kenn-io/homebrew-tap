class Kata < Formula
  desc "Git-native issue tracking for agentic development"
  homepage "https://katatracker.com"
  version "0.26.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/kata/releases/download/v0.26.0/kata_0.26.0_homebrew_darwin_amd64.tar.gz"
      sha256 "69214a4b46d6eae85d2b246375c41bf0382d78c3e65538bb6425d12e43357727"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/kata/releases/download/v0.26.0/kata_0.26.0_homebrew_darwin_arm64.tar.gz"
      sha256 "6a7453762d8e3cf1fc8348fe063e0f894f0b8dd5e1af83e2e00a9dd13fe5e959"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/kata/releases/download/v0.26.0/kata_0.26.0_homebrew_linux_amd64.tar.gz"
      sha256 "2a2621c8248b4924ab59d631014957322aab7ae0259cc1ebc86bd1e5551871ec"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/kata/releases/download/v0.26.0/kata_0.26.0_homebrew_linux_arm64.tar.gz"
      sha256 "e624245af2e04501963087133a4fddf476b58786b1aed7ed1117b3ff065decc3"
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
