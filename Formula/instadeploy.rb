# Rendered by scripts/publish-public.sh at each release of instadeploy: do not
# edit by hand, the next release overwrites it.
class Instadeploy < Formula
  desc "Instant, agent-native deploys that keep working when CI is down"
  homepage "https://github.com/djabiridrissou/instadeploy-releases"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/djabiridrissou/instadeploy-releases/releases/download/v#{version}/instadeploy_#{version}_darwin_arm64.tar.gz"
      sha256 "01dda03939ffb9e788b2eafb93ccc586d02956598ad68deeddde99606da249bd"
    end
    on_intel do
      url "https://github.com/djabiridrissou/instadeploy-releases/releases/download/v#{version}/instadeploy_#{version}_darwin_amd64.tar.gz"
      sha256 "d81e087b214de38876be645551865dc8f14c01248c171db251164e01a6a27845"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/djabiridrissou/instadeploy-releases/releases/download/v#{version}/instadeploy_#{version}_linux_arm64.tar.gz"
      sha256 "8d1fa44cd9cf5bed6c9425a399b4a8344d611e6204a2db0a12ec4ccaa2d70b52"
    end
    on_intel do
      url "https://github.com/djabiridrissou/instadeploy-releases/releases/download/v#{version}/instadeploy_#{version}_linux_amd64.tar.gz"
      sha256 "94fe18c1f76ad11e94adcee5a0d9d5986b507f6a0c2a92f931ed97105f4fefac"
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
