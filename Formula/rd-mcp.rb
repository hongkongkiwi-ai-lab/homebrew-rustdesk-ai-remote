class RdMcp < Formula
  desc "RustDesk AI Remote MCP gateway (rd-mcp & rd-mcp-devices)"
  homepage "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote"
  license "AGPL-3.0-only"

  # Source build default until the first tagged precompiled release is auto-synced
  # by `.github/workflows/auto-update.yml` (scripts/update-formula.rb).
  url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote.git",
      branch: "main"
  version "0.1.0"

  head "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote.git",
       branch: "main"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on "rust" => :build

  def install
    ENV["RDMCP_UPDATE_REPO"] = "hongkongkiwi-ai-lab/rustdesk-ai-remote"
    cd "gateway" do
      system "cargo", "build", "--release", "--locked", "--bin", "rd-mcp", "--bin", "rd-mcp-devices"
      bin.install "target/release/rd-mcp"
      bin.install "target/release/rd-mcp-devices"
    end
  end

  def caveats
    <<~EOS
      Quick start:
        rd-mcp --doctor
        rd-mcp --mcp-config
        rd-mcp-devices

      Streamable HTTP MCP + REST API:
        RDAI_TOKEN="$(openssl rand -hex 32)" rd-mcp --http --mcp-http --listen 127.0.0.1:8090

      On macOS, run headless-client in an Apple Container or Docker using the fork's
      Containerfile or docker/apple-container.sh (ghcr.io/hongkongkiwi-ai-lab/rustdesk-ai-remote:latest).
    EOS
  end

  test do
    assert_match "rd-mcp", shell_output("#{bin}/rd-mcp --version")
    cfg = JSON.parse(shell_output("#{bin}/rd-mcp --mcp-config"))
    assert_equal ["--mcp"], cfg.dig("mcpServers", "rd-mcp", "args")
  end
end
