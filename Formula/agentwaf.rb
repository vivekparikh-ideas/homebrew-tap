class Agentwaf < Formula
  desc "Sub-millisecond inline runtime firewall and OS sandbox for MCP AI agents"
  homepage "https://github.com/vivekparikh-ideas/agentwaf"
  version "0.4.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vivekparikh-ideas/agentwaf/releases/download/v0.4.1/agentwaf_v0.4.1_darwin_arm64.tar.gz"
      sha256 "4a7d5bffab5279d6824edd8139ae2b43bf405b01701f4443953b7a373fe012f6"
    else
      url "https://github.com/vivekparikh-ideas/agentwaf/releases/download/v0.4.1/agentwaf_v0.4.1_darwin_amd64.tar.gz"
      sha256 "508f5d842982fcd127455ab3493eb00824896b899f6bf1bb66ebca6c3a2ef3a0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vivekparikh-ideas/agentwaf/releases/download/v0.4.1/agentwaf_v0.4.1_linux_arm64.tar.gz"
      sha256 "667d83dd522787dc7436dccc81422660eb052dbd10ff93a89e3d3cee89dbec5a"
    else
      url "https://github.com/vivekparikh-ideas/agentwaf/releases/download/v0.4.1/agentwaf_v0.4.1_linux_amd64.tar.gz"
      sha256 "06432f7904b458b2e4c84b8e5166cf2828bb8b4ffc753fb2963185837c2ab495"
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
