class Agentwaf < Formula
  desc "Sub-millisecond inline runtime firewall and OS sandbox for MCP AI agents"
  homepage "https://github.com/vivekparikh-ideas/agentwaf"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vivekparikh-ideas/agentwaf/releases/download/v0.4.0/agentwaf_v0.4.0_darwin_arm64.tar.gz"
      sha256 "b601ce2aaa161a83270bd05cd9a8c71a9cb4d07fc62733a994162d6daf6793db"
    else
      url "https://github.com/vivekparikh-ideas/agentwaf/releases/download/v0.4.0/agentwaf_v0.4.0_darwin_amd64.tar.gz"
      sha256 "df5d80d1b64b141756157a7a1053f0b5937a7f5f9a42e9eeaf73aca5292fc6ac"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vivekparikh-ideas/agentwaf/releases/download/v0.4.0/agentwaf_v0.4.0_linux_arm64.tar.gz"
      sha256 "08fabc198d4c932ae539374db55e96b3ea055fdae6ed5ce0fc2530e07c849da0"
    else
      url "https://github.com/vivekparikh-ideas/agentwaf/releases/download/v0.4.0/agentwaf_v0.4.0_linux_amd64.tar.gz"
      sha256 "ada10172dc3de270f19ecbc385042258106680e08cbadab1557bc3e8d6fefeb5"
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
