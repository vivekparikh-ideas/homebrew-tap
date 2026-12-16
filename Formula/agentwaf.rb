class Agentwaf < Formula
  desc "Sub-millisecond inline runtime firewall and OS sandbox for MCP AI agents"
  homepage "https://github.com/vivekparikh-ideas/agentwaf"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vivekparikh-ideas/agentwaf/releases/download/v0.3.0/agentwaf_v0.3.0_darwin_arm64.tar.gz"
      sha256 "395230673a01cecdd6d3bc6435be06533d03025cfdaf3e2e1e3917b079d8295d"
    else
      url "https://github.com/vivekparikh-ideas/agentwaf/releases/download/v0.3.0/agentwaf_v0.3.0_darwin_amd64.tar.gz"
      sha256 "e59d6455d3d04bfa8b281833e086b43810ae324979cb7abced85e8add33e41eb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vivekparikh-ideas/agentwaf/releases/download/v0.3.0/agentwaf_v0.3.0_linux_arm64.tar.gz"
      sha256 "738972ea6c0644b6562f565cf54ca53405652d22e8b6d0d1e17bfe38fbd5e0a2"
    else
      url "https://github.com/vivekparikh-ideas/agentwaf/releases/download/v0.3.0/agentwaf_v0.3.0_linux_amd64.tar.gz"
      sha256 "dbdbc6191e4908eb991c78fd49684aaec3b89b42dd2a7bf1fed6aa7dcc3dd6c4"
    end
  end

  def install
    bin.install "agentwaf"
  end

  test do
    output = shell_output("#{bin}/agentwaf demo")
    assert_match "IFC-EXFIL-01", output
  end
end
