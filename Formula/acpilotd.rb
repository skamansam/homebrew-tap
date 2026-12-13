class Acpilotd < Formula
  desc "The Acpilot daemon: owns sessions, agents, permissions and terminals"
  homepage "https://github.com/skamansam/acpilot"
  version "0.2.32"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.32/acpilotd-aarch64-apple-darwin.tar.gz"
      sha256 "d6d457808ac40010386baca12ec0e7bc4ddf246d9a3f0db43f211930550a12a7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.32/acpilotd-x86_64-apple-darwin.tar.gz"
      sha256 "75f5bcef97d6a2670565a5109bd98b324bd850a350acac1e6046ff1bd92a1173"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.32/acpilotd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8ce86f071a40925cbb796a42d9c77593711c5975978d2980f98ea00134dba16f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skamansam/acpilot/releases/download/v0.2.32/acpilotd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fc62ca1bf7f19dcefc10adf2061d839e40d6160ee32aeecb0f6e2d7a2d2635ff"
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
