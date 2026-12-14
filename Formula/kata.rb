class Kata < Formula
  desc "Git-native issue tracking for agentic development"
  homepage "https://katatracker.com"
  version "0.27.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/kata/releases/download/v0.27.0/kata_0.27.0_homebrew_darwin_amd64.tar.gz"
      sha256 "739006a0553b4dfc9bb576d5742eb236f1f65f4971dadb1af4b6afba8670017a"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/kata/releases/download/v0.27.0/kata_0.27.0_homebrew_darwin_arm64.tar.gz"
      sha256 "c95ca482c263a69b38c7ef4b8805052a25d7e2d019f1340315a17382a2fc54fc"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/kata/releases/download/v0.27.0/kata_0.27.0_homebrew_linux_amd64.tar.gz"
      sha256 "6c99304eebdf135beb9f7937fd7ade27e863b245bd6eb7bd0f1b6228accb8ac5"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/kata/releases/download/v0.27.0/kata_0.27.0_homebrew_linux_arm64.tar.gz"
      sha256 "58b4110b8ca5badc7c33a01b918673f2dbc59bc15939e9a3a8ab90a919a0a971"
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
