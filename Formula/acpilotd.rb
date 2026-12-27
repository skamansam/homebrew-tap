class Acpilotd < Formula
  desc "The Acpilot daemon: owns sessions, agents, permissions and terminals"
  homepage "https://github.com/skamansam/acpilot"
  version "0.2.38"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.38/acpilotd-aarch64-apple-darwin.tar.gz"
      sha256 "df47592692e64e51aa584e88a09a6e6f86295c923ff06dcd816e45203f51e0e9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.38/acpilotd-x86_64-apple-darwin.tar.gz"
      sha256 "3cbe08c04d22465c74bffb899bbdc942e96b1706ca0e2dac211c4144ea42fb73"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.38/acpilotd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "655a22c8aae116b50d211b82475f84e5bedf7d615e3eefd7de9e177b746fb4a6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.38/acpilotd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4058187a5887aac67ead8c4da762e8cf5b30b8433ae97c150413654485519d58"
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
