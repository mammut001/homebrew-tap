class Pipishrimp < Formula
  desc "Terminal coding agent powered by the pipi-shrimp-agent core"
  homepage "https://github.com/mammut001/pipi-shrimp-agent"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mammut001/pipi-shrimp-agent/releases/download/cli-v0.1.2/pipishrimp-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "4fec67c363c449fffb93fefebd07bbcd092896b1738634c146a176bee1f6b2f6"
    end
    on_intel do
      url "https://github.com/mammut001/pipi-shrimp-agent/releases/download/cli-v0.1.2/pipishrimp-0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "0dde28ad1fd63919e61d7861d7ac0e9ce17e520bf2702e567d721b0c9108d29a"
    end
  end

  on_linux do
    depends_on "dbus"

    on_arm do
      url "https://github.com/mammut001/pipi-shrimp-agent/releases/download/cli-v0.1.2/pipishrimp-0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9ae56d94b9efe56a7260583fdd12aa820c0627b75c2ba0ae8d487a9c294f648d"
    end
    on_intel do
      url "https://github.com/mammut001/pipi-shrimp-agent/releases/download/cli-v0.1.2/pipishrimp-0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b9315ebd0ed2f42602317024a3ee6150554d3f4441bef068d16b254416d866af"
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
