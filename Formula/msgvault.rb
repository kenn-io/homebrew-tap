class Msgvault < Formula
  desc "Archive a lifetime of email and chat with offline search and analytics"
  homepage "https://github.com/kenn-io/msgvault"
  version "0.27.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/msgvault/releases/download/v0.27.0/msgvault_0.27.0_homebrew_darwin_amd64.tar.gz"
      sha256 "087981b51a9dd41847bfaaac572c5e398df95e3b5ad8f5706798e5e9ccb569bc"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/msgvault/releases/download/v0.27.0/msgvault_0.27.0_homebrew_darwin_arm64.tar.gz"
      sha256 "319535efa89220ad3c66665876c01ef0d5299c03e046f06dc3412fdbf5daa711"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/msgvault/releases/download/v0.27.0/msgvault_0.27.0_homebrew_linux_amd64.tar.gz"
      sha256 "3e766afc84b4327bbd1606a3d6ca39028ebea3137fae9f1debe0776e14501fc7"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/msgvault/releases/download/v0.27.0/msgvault_0.27.0_homebrew_linux_arm64.tar.gz"
      sha256 "7cde34d694989a264951b5027b30327db55f426128a5aa68b75e5a06957159b4"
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
