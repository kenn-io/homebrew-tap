class Docbank < Formula
  desc "Store, search, and export documents with version history"
  homepage "https://docbank.ai"
  version "0.22.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/docbank/releases/download/v0.22.0/docbank_0.22.0_homebrew_darwin_amd64.tar.gz"
      sha256 "f5545313916b212602766905838e7f3b0ec7b0548ff4d1e989753c0a4d3c1444"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/docbank/releases/download/v0.22.0/docbank_0.22.0_homebrew_darwin_arm64.tar.gz"
      sha256 "d0b11e1fc98d801e4e8d1a65ded443ce55ceffe20a231312431a86745bb657ae"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/docbank/releases/download/v0.22.0/docbank_0.22.0_homebrew_linux_amd64.tar.gz"
      sha256 "9a1a53cb2c3a284592e9b3eef94bd02cbd28674ae5503400e0edf2139a62e67b"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/docbank/releases/download/v0.22.0/docbank_0.22.0_homebrew_linux_arm64.tar.gz"
      sha256 "548c91f5676ff24d3c6b604eaaa81c81b0e0125e8309c55ed32b7185b3ab9e40"
    end
  end

  def install
    bin.install "docbank"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docbank version")
  end
end
