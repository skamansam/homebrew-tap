class AcpilotCli < Formula
  desc "The acpilot command line: a typed client for the daemon API"
  homepage "https://github.com/skamansam/acpilot"
  version "0.2.35"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.35/acpilot-cli-aarch64-apple-darwin.tar.gz"
      sha256 "e0af30a54da829fa2e31a173f84bc53384867239da911087f6ac894af7f363ad"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.35/acpilot-cli-x86_64-apple-darwin.tar.gz"
      sha256 "281fc8e5a36f7efb34caa44f65430c7261a9f8992b3776783ec1274da5527ac2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.35/acpilot-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "25f68ef2138044d8d1c03a37b6ff7d59f955e35bd6dfac4d4e452f4dd6d37bd7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.35/acpilot-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "218dd0eabbf49a16989ae9295d08abf03aa9baae69e6d8b1e80ad1cca8882d15"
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
