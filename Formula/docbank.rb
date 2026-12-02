class Docbank < Formula
  desc "Store, search, and export documents with version history"
  homepage "https://docbank.ai"
  version "0.19.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/docbank/releases/download/v0.19.0/docbank_0.19.0_homebrew_darwin_amd64.tar.gz"
      sha256 "6a56bf5d88b53254458a25188094b58b90be1d79f8dc537119997afd31dba5ff"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/docbank/releases/download/v0.19.0/docbank_0.19.0_homebrew_darwin_arm64.tar.gz"
      sha256 "7feb2de45b3d4d79e9d51b89c6da03a0c19a0082816088fda32fe09d348bf214"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/docbank/releases/download/v0.19.0/docbank_0.19.0_homebrew_linux_amd64.tar.gz"
      sha256 "d1f577a1525ee06339c55822842863865b1893c0053382bb3263c35adbdabb63"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/docbank/releases/download/v0.19.0/docbank_0.19.0_homebrew_linux_arm64.tar.gz"
      sha256 "e2bb6af939811d89064e96db7f2171a1e77889fec6d1dbf0e80041d02b3acb93"
    end
  end

  def install
    bin.install "docbank"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docbank version")
  end
end
