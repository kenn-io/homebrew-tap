class Msgvault < Formula
  desc "Archive a lifetime of email and chat with offline search and analytics"
  homepage "https://github.com/kenn-io/msgvault"
  version "0.29.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/msgvault/releases/download/v0.29.0/msgvault_0.29.0_homebrew_darwin_amd64.tar.gz"
      sha256 "d5c17f9a71fbdf784cc5abe0399f9b8e6de2d6f31edfac69828af319e011a087"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/msgvault/releases/download/v0.29.0/msgvault_0.29.0_homebrew_darwin_arm64.tar.gz"
      sha256 "75a66adb45e8fa95327c09731d4adc841f751e15ba4996628436558b73d20049"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/msgvault/releases/download/v0.29.0/msgvault_0.29.0_homebrew_linux_amd64.tar.gz"
      sha256 "3ad36385d5e7d7057f9903de717c7a94effd480ae8ebfd54cf4bb4a6eba2c6fd"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/msgvault/releases/download/v0.29.0/msgvault_0.29.0_homebrew_linux_arm64.tar.gz"
      sha256 "f880bb48512662511c9a641d093568f800913784975cd8d46a4f97f85b8ac7cf"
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
