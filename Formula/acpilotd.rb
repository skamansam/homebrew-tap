class Acpilotd < Formula
  desc "The Acpilot daemon: owns sessions, agents, permissions and terminals"
  homepage "https://github.com/skamansam/acpilot"
  version "0.2.11"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.11/acpilotd-aarch64-apple-darwin.tar.gz"
      sha256 "22a8ad891a0de1b6753ecb35a267f905a060bd7515229d3f61b9ca60ea7651b3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.11/acpilotd-x86_64-apple-darwin.tar.gz"
      sha256 "48d4fcd6edcc7ec9f984d69a17a5de0e1d7c40feb5d9cdb7a794277974ad5479"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.11/acpilotd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9872cc0989a89fb816a242b3bc2ba63cdd615052e8fbb763d709559e698b4fee"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.11/acpilotd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aac1d977375490c0211cccd35b48bead47a87abdeaf117f7af20082ae701bd17"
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
      bin.install "acpilotd"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "acpilotd"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "acpilotd"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "acpilotd"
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
