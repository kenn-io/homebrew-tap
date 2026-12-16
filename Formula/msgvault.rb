class Msgvault < Formula
  desc "Archive a lifetime of email and chat with offline search and analytics"
  homepage "https://github.com/kenn-io/msgvault"
  version "0.28.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/msgvault/releases/download/v0.28.0/msgvault_0.28.0_homebrew_darwin_amd64.tar.gz"
      sha256 "a9d7733acc3a11018607923fdc2f3b54ae0545bb32a9ba9843f95f2a17bac717"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/msgvault/releases/download/v0.28.0/msgvault_0.28.0_homebrew_darwin_arm64.tar.gz"
      sha256 "4f2b35910738d23a1f68368e953d91ba411437171bb584f63cfe3745a6f74a88"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/msgvault/releases/download/v0.28.0/msgvault_0.28.0_homebrew_linux_amd64.tar.gz"
      sha256 "bb023a34b798cd3c787e263eaa476c299131c37b32c477d05db816b01833699b"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/msgvault/releases/download/v0.28.0/msgvault_0.28.0_homebrew_linux_arm64.tar.gz"
      sha256 "bee869656d40c8e282e708a94fda919f8085a4fb021cfac671b50bfb216c478c"
    end
  end

  def install
    bin.install "msgvault"
  end

  test do
    ENV["MSGVAULT_HOME"] = testpath
    port = free_port
    (testpath/"config.toml").write <<~TOML
      [server]
      api_port = #{port}
    TOML

    system bin/"msgvault", "init-db"
    assert_path_exists testpath/"msgvault.db"
    assert_match "<title>msgvault</title>", shell_output("curl --fail --silent http://127.0.0.1:#{port}/")
    system bin/"msgvault", "build-cache"
    assert_match(/Messages:\s+0/, shell_output("#{bin}/msgvault stats"))
  ensure
    system bin/"msgvault", "daemon", "stop"
  end
end
