class Kata < Formula
  desc "Git-native issue tracking for agentic development"
  homepage "https://katatracker.com"
  version "0.28.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/kata/releases/download/v0.28.0/kata_0.28.0_homebrew_darwin_amd64.tar.gz"
      sha256 "141e47eacc21c8a402241b2a771e001dc66d97907a27dbc776aab88131b5fb05"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/kata/releases/download/v0.28.0/kata_0.28.0_homebrew_darwin_arm64.tar.gz"
      sha256 "089fc1d928bfd55c035b111f92dce50440de0f0a61e5852bf79738c8d6ba5713"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/kata/releases/download/v0.28.0/kata_0.28.0_homebrew_linux_amd64.tar.gz"
      sha256 "46f6158fc299ccc5e01427485de44788e971d1b01f3f48682f36bedd797fd0d9"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/kata/releases/download/v0.28.0/kata_0.28.0_homebrew_linux_arm64.tar.gz"
      sha256 "89769b5c7f3b40ba368a2dd4d38fb7c1831f3c3674b7567f81c34a7a28dcfd53"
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
