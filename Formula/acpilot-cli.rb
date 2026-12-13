class AcpilotCli < Formula
  desc "The acpilot command line: a typed client for the daemon API"
  homepage "https://github.com/skamansam/acpilot"
  version "0.2.31"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.31/acpilot-cli-aarch64-apple-darwin.tar.gz"
      sha256 "5acac8472868bf7d60643f188d1cf8876e2ae1cac3353fe786c4859c91e8a399"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.31/acpilot-cli-x86_64-apple-darwin.tar.gz"
      sha256 "eab714be046e1e639b2488d3f54b3bdd263326e059a15c831a16ffd4fbd8011c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.31/acpilot-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8f30616fe417365c1f06556e70b8c77d29f2921c548af8e3d10efc3be2573212"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.31/acpilot-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6267fe586b22072794ebc7d8ee0a75d7f9bd66ec7f17d7d8e0fa54fc93a18db9"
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
