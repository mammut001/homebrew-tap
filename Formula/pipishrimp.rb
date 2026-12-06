class Pipishrimp < Formula
  desc "Terminal coding agent powered by the pipi-shrimp-agent core"
  homepage "https://github.com/mammut001/pipi-shrimp-agent"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mammut001/pipi-shrimp-agent/releases/download/cli-v0.1.3/pipishrimp-0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "654ea6fe06de5da76a46274a785c5e1435cf1bc9a99af637015e5b4e161153f7"
    end
    on_intel do
      url "https://github.com/mammut001/pipi-shrimp-agent/releases/download/cli-v0.1.3/pipishrimp-0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "233b094c7f4598ee38cdde757ade23af463e9d52e8113c7bba042e4ced65a320"
    end
  end

  on_linux do
    depends_on "dbus"

    on_arm do
      url "https://github.com/mammut001/pipi-shrimp-agent/releases/download/cli-v0.1.3/pipishrimp-0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e3f586aeea71aa8dae6cac6b3c2e93aa35e043e2d54d9f0ec456b8a96852f1e9"
    end
    on_intel do
      url "https://github.com/mammut001/pipi-shrimp-agent/releases/download/cli-v0.1.3/pipishrimp-0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c9f82adb5431e86b22b13929a2b4ed587a07995e66566e0651a85adc6de197f2"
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
