class RdMcp < Formula
  desc "RustDesk AI Remote MCP gateway (rd-mcp & rd-mcp-devices)"
  homepage "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote"
  version "0.5.1"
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
      url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote/releases/download/v0.5.1/rd-mcp-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "4efcd3a7d8e8fb4ff415777766e61937706f8a51d6fbb7814564408f20e211b1"
    end
    on_intel do
      url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote/releases/download/v0.5.1/rd-mcp-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "4fc598177db2afa50aaff824501383b19275d0cddd93ae81d5646f22d740541e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote/releases/download/v0.5.1/rd-mcp-0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "83403aa07acf81d13e863e296eb7197bca57c334dfd91760082214081dc98845"
    end
    on_intel do
      url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote/releases/download/v0.5.1/rd-mcp-0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e117584ab22526053c644a1e061442a530430c6966464df522a45ead9ad5867e"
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
