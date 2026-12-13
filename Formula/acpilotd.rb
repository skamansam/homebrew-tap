class Acpilotd < Formula
  desc "The Acpilot daemon: owns sessions, agents, permissions and terminals"
  homepage "https://github.com/skamansam/acpilot"
  version "0.2.31"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.31/acpilotd-aarch64-apple-darwin.tar.gz"
      sha256 "3ce1b86a850341be0ad523cd4894390bfb26da8e802b47c545f0f7682cd090d7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.31/acpilotd-x86_64-apple-darwin.tar.gz"
      sha256 "f5b60799e2e9a93bea4e2197382a85546e17d789bba1afc01d2da7867f8f2369"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.31/acpilotd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d49368802fe82ecdca778ec6a06b2e0c4bc79bfc9a3f004c8a99b5e1560f8547"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.31/acpilotd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7cfeab79138bba9ebb628132a14bb139020540e1005708252708b0471afd77a7"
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
