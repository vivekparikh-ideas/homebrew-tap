class Agentwaf < Formula
  desc "Sub-millisecond inline runtime firewall and OS sandbox for MCP AI agents"
  homepage "https://github.com/vivekparikh-ideas/agentwaf"
  version "0.4.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vivekparikh-ideas/agentwaf/releases/download/v0.4.2/agentwaf_v0.4.2_darwin_arm64.tar.gz"
      sha256 "c019f17eedf7615407685b5a6bf239cb725217995dfd24740174a9d4913efe94"
    else
      url "https://github.com/vivekparikh-ideas/agentwaf/releases/download/v0.4.2/agentwaf_v0.4.2_darwin_amd64.tar.gz"
      sha256 "6b889016ea4b90c28ab9dc7fff35b6eda97a8e95090ad04271d84a4cef11ff86"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vivekparikh-ideas/agentwaf/releases/download/v0.4.2/agentwaf_v0.4.2_linux_arm64.tar.gz"
      sha256 "9752b3e647c902cdeb53d92caf60ad1045aee36cf9caa04b8ada2f4a95c9fb18"
    else
      url "https://github.com/vivekparikh-ideas/agentwaf/releases/download/v0.4.2/agentwaf_v0.4.2_linux_amd64.tar.gz"
      sha256 "131bdd8866c6c27ac280b4cfbfc3ad8a4828594f04ebe23120caf429583dc154"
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
