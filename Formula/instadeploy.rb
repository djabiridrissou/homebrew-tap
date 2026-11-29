# Rendered by scripts/publish-public.sh at each release of instadeploy: do not
# edit by hand, the next release overwrites it.
class Instadeploy < Formula
  desc "Instant, agent-native deploys that keep working when CI is down"
  homepage "https://github.com/djabiridrissou/instadeploy-releases"
  version "0.7.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/djabiridrissou/instadeploy-releases/releases/download/v#{version}/instadeploy_#{version}_darwin_arm64.tar.gz"
      sha256 "fb34dd49d3afb962df1c011a1eba9b146ae3d830b53a1f0aac415b54bfe05b1b"
    end
    on_intel do
      url "https://github.com/djabiridrissou/instadeploy-releases/releases/download/v#{version}/instadeploy_#{version}_darwin_amd64.tar.gz"
      sha256 "31fca7f498fcbc13f1cf504a492933bb9cf8bc31d03a491a5a69cb5d7aac1a53"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/djabiridrissou/instadeploy-releases/releases/download/v#{version}/instadeploy_#{version}_linux_arm64.tar.gz"
      sha256 "a8ea176b9dee38497229b3dcf8780b4d1e76f5a35f8d706f2e958a7e38856ae9"
    end
    on_intel do
      url "https://github.com/djabiridrissou/instadeploy-releases/releases/download/v#{version}/instadeploy_#{version}_linux_amd64.tar.gz"
      sha256 "7474f41c9c38df7c39d47dee61b2c14e1f5dec24e033cf6999b206e35c1ef78f"
    end
  end

  def install
    bin.install "instadeploy"
  end

  def caveats
    <<~EOS
      Start: cd my-project && instadeploy init
      Agent: instadeploy agent setup   (Claude Code / Cursor through MCP)
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/instadeploy version")
  end
end
