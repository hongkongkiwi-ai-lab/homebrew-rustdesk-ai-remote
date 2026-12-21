class RdMcp < Formula
  desc "RustDesk AI Remote MCP gateway (rd-mcp & rd-mcp-devices)"
  homepage "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote"
  version "0.5.0"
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
      url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote/releases/download/v0.5.0/rd-mcp-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "f951f604ff5323373a54d432d53c3a095ffd37f05fa8f2b367cf21054f1750c3"
    end
    on_intel do
      url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote/releases/download/v0.5.0/rd-mcp-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "9924bd2933ab8de278f547c99038398759abe88dadbae039a2d19ed14c96d1c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote/releases/download/v0.5.0/rd-mcp-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5a4eeaf30898a07b19866590222eb8e50ddeb492c5e160074809bf2642df8301"
    end
    on_intel do
      url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote/releases/download/v0.5.0/rd-mcp-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "df7693d7d7b18fb6ce29354ab849a149b988ce1b07d32728c927ab1a10984e53"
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
