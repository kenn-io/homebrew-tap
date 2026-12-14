class Docbank < Formula
  desc "Store, search, and export documents with version history"
  homepage "https://docbank.ai"
  version "0.21.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/docbank/releases/download/v0.21.0/docbank_0.21.0_homebrew_darwin_amd64.tar.gz"
      sha256 "5b0f305c257556f4c9776ce271ee60c07c62b676ed16133a7dc52ad26e4d4cfb"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/docbank/releases/download/v0.21.0/docbank_0.21.0_homebrew_darwin_arm64.tar.gz"
      sha256 "9f55222cf5dd44d351f2f512a1207def838c205c5715bbb19531ab589cf171a7"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/docbank/releases/download/v0.21.0/docbank_0.21.0_homebrew_linux_amd64.tar.gz"
      sha256 "8de6894d64ad9c3bd83380dec0238518799e56c8adf731951e7625ea65fe72fb"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/docbank/releases/download/v0.21.0/docbank_0.21.0_homebrew_linux_arm64.tar.gz"
      sha256 "ae067b53bde88a33f8c4c1502ec16fdc30af87776a4068cbf405097456094c12"
    end
  end

  def install
    bin.install "docbank"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docbank version")
  end
end
