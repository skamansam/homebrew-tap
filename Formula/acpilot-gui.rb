class AcpilotGui < Formula
  desc "The native desktop app"
  homepage "https://github.com/skamansam/acpilot"
  version "0.2.18"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.18/acpilot-gui-aarch64-apple-darwin.tar.gz"
      sha256 "644e740224f28c2820881469a1a6ee34505cbc192a727706b6a90fb6f0b458e3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.18/acpilot-gui-x86_64-apple-darwin.tar.gz"
      sha256 "5b46a6b2303231cacf754ef21b0434cdd790ef4d5de1ceb4df5faba0b8f1f48a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.18/acpilot-gui-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "06152d923af05618b5a8cbe9cfe4aa0daf632a223b5335c091b9368a226200d5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.18/acpilot-gui-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ab1682368cd55dcb0bf3e08aec88a9f67808f5b03125e88e542e80c17283bfeb"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {}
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
      bin.install "acpilot-gui"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "acpilot-gui"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "acpilot-gui"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "acpilot-gui"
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
