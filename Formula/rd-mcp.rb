class RdMcp < Formula
  desc "RustDesk AI Remote MCP gateway (rd-mcp & rd-mcp-devices)"
  homepage "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote"
  version "0.4.0"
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
      url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote/releases/download/v0.4.0/rd-mcp-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "d57a20efcca6e80ac0e9518c422a18b4a36b3fde76b0d72a3c6b16b8642ef12a"
    end
    on_intel do
      url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote/releases/download/v0.4.0/rd-mcp-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "2d0c615ed8b0aa3b6f59a4d5dda3582dc4d327713b1f92dbc2535f88b057e8f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote/releases/download/v0.4.0/rd-mcp-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5d6aeb9b165bc412c75fef7a96d7d55391fe4be3279fda9f140de10edc7606ca"
    end
    on_intel do
      url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote/releases/download/v0.4.0/rd-mcp-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0c81299195748716f780a7347c8aa7b019cedaeb882089168e37d631ed3097f8"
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
