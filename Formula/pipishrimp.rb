# Template: at-sign delimited upper-case placeholders are filled in by
# packaging/scripts/render-formula.sh. Do not publish this file as-is.
class Pipishrimp < Formula
  desc "Terminal coding agent powered by the pipi-shrimp-agent core"
  homepage "https://github.com/mammut001/pipi-shrimp-agent"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mammut001/pipi-shrimp-agent/releases/download/cli-v0.1.0/pipishrimp-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "da67879f4c6786a7bd08bb29e98d922d0f2104ab5ea510289839cb99c11bf5b2"
    end
    on_intel do
      url "https://github.com/mammut001/pipi-shrimp-agent/releases/download/cli-v0.1.0/pipishrimp-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "3f4b5c66d0ad904206b95075af652eda03fdcb8f7a83b64b7d3134980b3269fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mammut001/pipi-shrimp-agent/releases/download/cli-v0.1.0/pipishrimp-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0b18ca8f45cc352678194c3daffb795a80dbc5f55759117fcfbe6ea041141d41"
    end
    on_intel do
      url "https://github.com/mammut001/pipi-shrimp-agent/releases/download/cli-v0.1.0/pipishrimp-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c11f8092adcca58c676016469e734865d284914d1c57e79ff37cd976484391e2"
    end
  end

  on_linux do
    depends_on "dbus"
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
