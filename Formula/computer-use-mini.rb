class ComputerUseMini < Formula
  desc "Single-binary safe Rust remote Computer-Use and Signed-In Chrome MCP server"
  homepage "https://github.com/joenayer/computer-use-mini"
  version "0.10.27"
  license any_of: ["MIT", "Apache-2.0"]

  on_linux do
    on_intel do
      url "https://github.com/joenayer/computer-use-mini/releases/download/v0.10.27/computer-use-mini-linux-x86_64.tar.gz"
      sha256 "38dc2a8fbaedfb74683b22ac2cc3d331cf798b66ea5e5d528db9e6926490b25c"
    end

    on_arm do
      url "https://github.com/joenayer/computer-use-mini/archive/refs/tags/v0.10.27.tar.gz"
      sha256 "9555e3069f6d2c50627ae3652f7c86840dc1b9e150a7057bfabf8775be300373"
      depends_on "rust" => :build
    end
  end

  on_macos do
    url "https://github.com/joenayer/computer-use-mini/archive/refs/tags/v0.10.27.tar.gz"
    sha256 "9555e3069f6d2c50627ae3652f7c86840dc1b9e150a7057bfabf8775be300373"
    depends_on "rust" => :build
  end

  def install
    if File.exist?("mini-mcpd")
      bin.install "mini-mcpd"
    else
      system "cargo", "install", *std_cargo_args
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mini-mcpd --version")
  end
end
