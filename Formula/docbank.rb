class Docbank < Formula
  desc "Store, search, and export documents with version history"
  homepage "https://docbank.ai"
  version "0.20.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/docbank/releases/download/v0.20.0/docbank_0.20.0_homebrew_darwin_amd64.tar.gz"
      sha256 "64fd9640873f2a36bb7daffbc868c2e6b87d1f57071855af250c0c254b2392d7"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/docbank/releases/download/v0.20.0/docbank_0.20.0_homebrew_darwin_arm64.tar.gz"
      sha256 "e26a185c82d2f4ba6a13351e17ae47054a622dcd260a33bf34f2ed20a2bda2fd"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/docbank/releases/download/v0.20.0/docbank_0.20.0_homebrew_linux_amd64.tar.gz"
      sha256 "68b471ef8645270c6ecfc8cb2926a5f051ee66e94d32079136c2445f0a7fcaaa"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/docbank/releases/download/v0.20.0/docbank_0.20.0_homebrew_linux_arm64.tar.gz"
      sha256 "3014ba6a488155a5380888e860cddf9ed3f179ab28f9c584772196bb7d1db6a8"
    end
  end

  def install
    bin.install "docbank"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docbank version")
  end
end
