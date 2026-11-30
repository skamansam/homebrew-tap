class AcpilotCli < Formula
  desc "The acpilot command line: a typed client for the daemon API"
  homepage "https://github.com/skamansam/acpilot"
  version "0.2.9"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.9/acpilot-cli-aarch64-apple-darwin.tar.gz"
      sha256 "b0dffc47139e96dee0a6df88833a6c0021d9e08aae5f84ae80548cb69e2956c9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.9/acpilot-cli-x86_64-apple-darwin.tar.gz"
      sha256 "5e9ee56d7cca48b63790ef4632aae02e2adc553d97feeec69274cde37d503828"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.9/acpilot-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c0d10dee5b603739f03573c3bd56c23c5b85f3d30e9d4df561cab8d3e3c25587"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.9/acpilot-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3f5506df9334831fdd45f2f4810582d5f6e0fdbc5238db7ed18bcd37dbc7cbc0"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
  }

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "acpilot"
      (bin/"install.json").write("{\"method\":\"brew\",\"version\":\"#{version}\"}")
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "acpilot"
      (bin/"install.json").write("{\"method\":\"brew\",\"version\":\"#{version}\"}")
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "acpilot"
      (bin/"install.json").write("{\"method\":\"brew\",\"version\":\"#{version}\"}")
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "acpilot"
      (bin/"install.json").write("{\"method\":\"brew\",\"version\":\"#{version}\"}")
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
