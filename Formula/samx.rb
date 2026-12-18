class Samx < Formula
  desc "samtools-compatible CLI and library for SAM, BAM, and CRAM"
  homepage "https://github.com/ravishar313/samx"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ravishar313/samx/releases/download/v0.2.0/samx-aarch64-apple-darwin.tar.xz"
      sha256 "e1ec80b1e5b4d48f9878b6f56b6f9e06ef849279073b5190092bf45be8f10f9e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ravishar313/samx/releases/download/v0.2.0/samx-x86_64-apple-darwin.tar.xz"
      sha256 "15a7042123b5ab14de44654ccbbff87131096d8f4724ce3640bab55cb7b3bbda"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ravishar313/samx/releases/download/v0.2.0/samx-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5a2881694f2ebe0448e61a0bb8a382e8d04a7a41164ce34e4c0769aa182b7bca"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ravishar313/samx/releases/download/v0.2.0/samx-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f757ba9694ad556dae72b20eb88fdf290e8688dd4640132e5809ab4877e26aaf"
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
