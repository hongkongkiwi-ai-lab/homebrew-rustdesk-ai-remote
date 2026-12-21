class RdMcp < Formula
  desc "RustDesk AI Remote MCP gateway (rd-mcp & rd-mcp-devices)"
  homepage "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote"
  version "0.2.0"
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
      url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote/releases/download/v0.2.0/rd-mcp-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "32d42ffaab2940440979d757525ab843c5edbf75ca6d7efb45433f050edef775"
    end
    on_intel do
      url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote/releases/download/v0.2.0/rd-mcp-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "bce35cabb7f06776b2c9df10925be6ee5e9c8b18466fd2e07848dc83b7697f28"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote/releases/download/v0.2.0/rd-mcp-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e2e71097b9e56a042230686d991772a8cdc07be626fc470b468315a22eeaacbe"
    end
    on_intel do
      url "https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote/releases/download/v0.2.0/rd-mcp-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7037feed94de55d153d21eb137e8a877e6ae38b630db4a6ff73dcaff4e767686"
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
