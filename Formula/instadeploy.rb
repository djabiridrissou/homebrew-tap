# Rendered by scripts/publish-public.sh at each release of instadeploy: do not
# edit by hand, the next release overwrites it.
class Instadeploy < Formula
  desc "Instant, agent-native deploys that keep working when CI is down"
  homepage "https://github.com/djabiridrissou/instadeploy-releases"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/djabiridrissou/instadeploy-releases/releases/download/v#{version}/instadeploy_#{version}_darwin_arm64.tar.gz"
      sha256 "898159e0e02ca3affe8b211bc7ca03824b21e5267d9899a9eb608423370d8fe3"
    end
    on_intel do
      url "https://github.com/djabiridrissou/instadeploy-releases/releases/download/v#{version}/instadeploy_#{version}_darwin_amd64.tar.gz"
      sha256 "6ce6dc7a42533f857b5eee23fdc07882561ac7fcadf28a4b1c55654961bbbae6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/djabiridrissou/instadeploy-releases/releases/download/v#{version}/instadeploy_#{version}_linux_arm64.tar.gz"
      sha256 "32dfe11ab12cda77f00e0d61d7d4b5b32e92a0496a09c5d08dcc991755991114"
    end
    on_intel do
      url "https://github.com/djabiridrissou/instadeploy-releases/releases/download/v#{version}/instadeploy_#{version}_linux_amd64.tar.gz"
      sha256 "03b7d8b60c9509887310d42d0fbcfebb2909f237f580b202c2ba06df43391a8e"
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
