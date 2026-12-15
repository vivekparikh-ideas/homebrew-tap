class Agentwaf < Formula
  desc "Sub-millisecond inline runtime firewall and OS sandbox for MCP AI agents"
  homepage "https://github.com/vivekparikh-ideas/agentwaf"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vivekparikh-ideas/agentwaf/releases/download/v0.2.0/agentwaf_v0.2.0_darwin_arm64.tar.gz"
      sha256 "044d081735a67ba17453fd224762e91d10bf5ae74ecca0ade6ab43a4d852ed4d"
    else
      url "https://github.com/vivekparikh-ideas/agentwaf/releases/download/v0.2.0/agentwaf_v0.2.0_darwin_amd64.tar.gz"
      sha256 "d4312fa3498d0a044003da2e36bb72e724e287770a25fbb857fcbf76a24683cb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vivekparikh-ideas/agentwaf/releases/download/v0.2.0/agentwaf_v0.2.0_linux_arm64.tar.gz"
      sha256 "01cd09bc25c65a49d40f8b3f3a835ce37106c8c18dd79fa02c9374a427b6aa39"
    else
      url "https://github.com/vivekparikh-ideas/agentwaf/releases/download/v0.2.0/agentwaf_v0.2.0_linux_amd64.tar.gz"
      sha256 "a350245f309fd1c15df56bb88cb543231aec49b5d38111455a2e4d9eaa2ef4b6"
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
