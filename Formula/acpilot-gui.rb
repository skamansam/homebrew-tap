class AcpilotGui < Formula
  desc "The native desktop app"
  homepage "https://github.com/skamansam/acpilot"
  version "0.2.10"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.10/acpilot-gui-aarch64-apple-darwin.tar.gz"
      sha256 "9222a0fbbff771108fa7b290c53207ccd24900d7ac23e8aedd6f7aeda48169bd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.10/acpilot-gui-x86_64-apple-darwin.tar.gz"
      sha256 "b964916b09b396058bf1fb0650c18da9b7dd06887dbb8b33dafa6f966aa2ac28"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.10/acpilot-gui-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5ae2503a292d05226883ddef2682001c4d39a8e2c1899756a1aab9ccd02671a7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.10/acpilot-gui-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ae8bf745d5ddae4360013df6e47713456491f5de50fa423552afb8d351b8fb23"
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
