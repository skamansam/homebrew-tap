class AcpilotGui < Formula
  desc "The native desktop app"
  homepage "https://github.com/skamansam/acpilot"
  version "0.2.9"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.9/acpilot-gui-aarch64-apple-darwin.tar.gz"
      sha256 "508c3bd0a3e9f7bcb85bdc36ec7fd2cb2a656b05c281d8540c6e78b45f94c941"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.9/acpilot-gui-x86_64-apple-darwin.tar.gz"
      sha256 "b59d084f125bf7b3012283867cd61078e58f5d413c8a8d299e30c5b5b6d55123"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.9/acpilot-gui-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9b99cf8989fc37fd5c025c42f24adeef6d506b9a6f65340d5eed8307bb13fce7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.9/acpilot-gui-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "501c6ea45e884467436cb02e3b2533b54c27955a3832fd9eb474e8143ade2ee2"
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
