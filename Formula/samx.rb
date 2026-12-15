class Samx < Formula
  desc "samtools-compatible CLI and library for SAM, BAM, and CRAM"
  homepage "https://github.com/ravishar313/samx"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ravishar313/samx/releases/download/v0.1.0/samx-aarch64-apple-darwin.tar.xz"
      sha256 "f5ee10f2e6f06e9ed80b096e3c7a3b4e828fd2c38af6f6a931cde289e2b3d861"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ravishar313/samx/releases/download/v0.1.0/samx-x86_64-apple-darwin.tar.xz"
      sha256 "2c8c128351dcbc4aef695d995922c8d2a75f5286d7ef889759c49d9686765c1d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ravishar313/samx/releases/download/v0.1.0/samx-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a0bec61b4c2009c4178e34703c88c2454943976f55a511365db4cc546c7fb21f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ravishar313/samx/releases/download/v0.1.0/samx-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a0c5c3478dee8eacba97c51e67b4ede2a9f136bcb352eb0966d4a8fb3c5364ba"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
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
      bin.install "samx"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "samx"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "samx"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "samx"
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
