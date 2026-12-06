class Pipishrimp < Formula
  desc "Terminal coding agent powered by the pipi-shrimp-agent core"
  homepage "https://github.com/mammut001/pipi-shrimp-agent"
  version "0.1.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mammut001/pipi-shrimp-agent/releases/download/cli-v0.1.4/pipishrimp-0.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "65349fa4e25ba8e6b359771d2b2b107cf7d38a8148d2762e7987d3eea16083d9"
    end
    on_intel do
      url "https://github.com/mammut001/pipi-shrimp-agent/releases/download/cli-v0.1.4/pipishrimp-0.1.4-x86_64-apple-darwin.tar.gz"
      sha256 "5ac361247f5bb2d39c7e084bb32a210fe7e62d17b5cad0abeed74fb50a5920ef"
    end
  end

  on_linux do
    depends_on "dbus"

    on_arm do
      url "https://github.com/mammut001/pipi-shrimp-agent/releases/download/cli-v0.1.4/pipishrimp-0.1.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f01004a4bbad9c3287d1c767b2d403420d31a8629cf0ebc7e3c5f4088705ac2"
    end
    on_intel do
      url "https://github.com/mammut001/pipi-shrimp-agent/releases/download/cli-v0.1.4/pipishrimp-0.1.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a854c5aab869f53dd7763ab23d09a962f48a68172b4743272509256cd74e22aa"
    end
  end

  def install
    bin.install "pipishrimp"
  end

  def caveats
    <<~EOS
      Reading PDFs (the agent's pdf_read tool, used by /research) needs poppler:
        brew install poppler
      On Linux the OS keychain needs libdbus (installed with this formula) and a
      secret-service daemon; without one the key is kept in a 0600 file in
      ~/.config/pipishrimp/secrets.toml. Setting the provider's API key
      environment variable (for example ANTHROPIC_API_KEY) avoids storing a key.
      The first run asks for a provider and API key; the key is stored in your OS keychain.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pipishrimp --version")
  end
end
