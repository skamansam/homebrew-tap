class Acpilotd < Formula
  desc "The Acpilot daemon: owns sessions, agents, permissions and terminals"
  homepage "https://github.com/skamansam/acpilot"
  version "0.2.28"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.28/acpilotd-aarch64-apple-darwin.tar.gz"
      sha256 "cfb91ff0d43ae44bad59d9ccdbc6eac3edb19682e4254095f279f8fae16990f6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.28/acpilotd-x86_64-apple-darwin.tar.gz"
      sha256 "a5d6b1b6f9f1b525d5f95bd88d9b5cd33ef82642b473baa1b0257517289325e5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.28/acpilotd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b7b68b417ebca7c5be7b7ec69304fda42cb1deb1f6156abd1d54e760019caac3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.28/acpilotd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dc182616885814f1b442e5a7fbc34524dbc36966f67ba86fb2fca821fa0ddc9d"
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
