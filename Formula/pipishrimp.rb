class Pipishrimp < Formula
  desc "Terminal coding agent powered by the pipi-shrimp-agent core"
  homepage "https://github.com/mammut001/pipi-shrimp-agent"
  version "0.1.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mammut001/pipi-shrimp-agent/releases/download/cli-v0.1.5/pipishrimp-0.1.5-aarch64-apple-darwin.tar.gz"
      sha256 "ada2eb2bd91e0932a822204e2d0cbc26fc0d3da303f2cf26f0d343b1fd048676"
    end
    on_intel do
      url "https://github.com/mammut001/pipi-shrimp-agent/releases/download/cli-v0.1.5/pipishrimp-0.1.5-x86_64-apple-darwin.tar.gz"
      sha256 "9467df87d6e53a4e00bf0a9d4951500c64ce65e99a20a92997dd78e58eea956f"
    end
  end

  on_linux do
    depends_on "dbus"

    on_arm do
      url "https://github.com/mammut001/pipi-shrimp-agent/releases/download/cli-v0.1.5/pipishrimp-0.1.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3c7eef8f406e1de544d384794ae22eaa2dd7e1a0224e3e4da6260c9d662a07f2"
    end
    on_intel do
      url "https://github.com/mammut001/pipi-shrimp-agent/releases/download/cli-v0.1.5/pipishrimp-0.1.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4e449caffa8730d24de911cd419070206178a680fd5f155ff3bafa4a54fb554a"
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
