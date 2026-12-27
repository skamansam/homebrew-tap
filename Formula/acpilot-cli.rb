class AcpilotCli < Formula
  desc "The acpilot command line: a typed client for the daemon API"
  homepage "https://github.com/skamansam/acpilot"
  version "0.2.38"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.38/acpilot-cli-aarch64-apple-darwin.tar.gz"
      sha256 "c4323db82526c793b4ab22aaac8a21ea8326f038dfa237b28f81c40484d6ec3b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.38/acpilot-cli-x86_64-apple-darwin.tar.gz"
      sha256 "0f6b82ec6b1eacd142c3de11d9dcb1362d8e9f266e1e882ac106d5d713858de4"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.38/acpilot-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "31ec738ec1d280e8c9c6911c859d9ae8202abd4f4d9585de7f7fd926d24df79c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.38/acpilot-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5a1b81f97d924510ad8b138b7cd510e96bcc4a1d5f45edaf0ca8b2106c0ba28d"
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
