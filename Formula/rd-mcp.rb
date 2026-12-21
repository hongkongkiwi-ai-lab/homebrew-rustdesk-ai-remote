class RdMcp < Formula
  desc "RustDesk AI Remote MCP gateway (rd-mcp & rd-mcp-devices)"
  homepage "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote"
  version "0.3.0"
  license "AGPL-3.0-only"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  head do
    url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote/releases/download/v0.3.0/rd-mcp-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "4af6befe886e6f4d5c54b5df7c18d7dce4fd5c5de15840a2bfd964283537f5e9"
    end
    on_intel do
      url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote/releases/download/v0.3.0/rd-mcp-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "3c0561c3d848344c3f40d4f6582a24a3b384ad90e08a072cc24ffd8e6f95451d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote/releases/download/v0.3.0/rd-mcp-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bba9400690b5a1fd579e7ec787e0bf3d7016e11c705685e15a97f85e3581832b"
    end
    on_intel do
      url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote/releases/download/v0.3.0/rd-mcp-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5600801cd0bb871d4f4c49e90388f064862adfccd7472842d8ffa608aed99d3f"
    end
  end

  def install
    if build.head?
      ENV["RDMCP_UPDATE_REPO"] = "hongkongkiwi-ai-lab/rustdesk-ai-remote"
      system "cargo", "install", *std_cargo_args(path: "gateway"), "--bin", "rd-mcp", "--bin", "rd-mcp-devices"
    else
      bin.install "rd-mcp"
      bin.install "rd-mcp-devices" if File.exist?("rd-mcp-devices")
      bin.install "headless-client" if File.exist?("headless-client")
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

      On macOS, run headless-client in an Apple Container or Docker using
      ghcr.io/hongkongkiwi-ai-lab/rustdesk-ai-remote:latest (or docker/apple-container.sh).
    EOS
  end

  test do
    assert_match "rd-mcp", shell_output("#{bin}/rd-mcp --version")
    cfg = JSON.parse(shell_output("#{bin}/rd-mcp --mcp-config"))
    assert_equal ["--mcp"], cfg.dig("mcpServers", "rd-mcp", "args")
  end
end
