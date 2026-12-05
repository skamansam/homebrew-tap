class AcpilotCli < Formula
  desc "The acpilot command line: a typed client for the daemon API"
  homepage "https://github.com/skamansam/acpilot"
  version "0.2.18"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.18/acpilot-cli-aarch64-apple-darwin.tar.gz"
      sha256 "468fa5532cc21aa60376c6da4fbfb85c081edb0e41d65c41f2508743126c5319"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.18/acpilot-cli-x86_64-apple-darwin.tar.gz"
      sha256 "ecce9519a4eb3731ccb80066996622579268c32509a18fe17e6a6ec8ccb1ad72"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.18/acpilot-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7b1ea9bc1a875ef67793d6309442c68a7f6c8f3d7f7086978ac1138ea72ccd2b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.18/acpilot-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "151ea12641e932ef84268048e362aab83fc8e5469cb6c67397870397efcbb560"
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
