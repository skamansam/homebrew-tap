class AcpilotGui < Formula
  desc "The native desktop app"
  homepage "https://github.com/skamansam/acpilot"
  version "0.2.24"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.24/acpilot-gui-aarch64-apple-darwin.tar.gz"
      sha256 "4bdadaafd11509b3036b3928027232321d7463bc7f6f0011d9f2301fabe8cd16"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.24/acpilot-gui-x86_64-apple-darwin.tar.gz"
      sha256 "48bfe3c4c4f796bad25ac85470283f4c08a283ea92ea0e18e5b956fc60a365f5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.24/acpilot-gui-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e9dc17e36955e7594b16e255b70cb00d77b9e3fcd7ffa4d4b456e9a5dd6328d9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.24/acpilot-gui-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "12ac8b7dc92469d9373f7dc5c462733885a3fa6718f65147c111772ced5157cd"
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
