class AcpilotGui < Formula
  desc "The native desktop app"
  homepage "https://github.com/skamansam/acpilot"
  version "0.2.22"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.22/acpilot-gui-aarch64-apple-darwin.tar.gz"
      sha256 "d064bd86d5064b5938e45dc4e586c445c01ea787aadb40c3b375b01b81971edc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.22/acpilot-gui-x86_64-apple-darwin.tar.gz"
      sha256 "0012e0e37b1d22e94a32400c4c4d14ace6ddae65c00a0214208e63f2ce16254d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.22/acpilot-gui-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ff65d2e8c4649c6c70fa62540ad0741e31bbbec71dcd0338c8bcd05297c7ad8a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.22/acpilot-gui-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0967d163b71384c35ada1cb9fb3c9e53b33f6aef303971ab0db8141667a5ba03"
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
