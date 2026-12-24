class Samx < Formula
  desc "samtools-compatible CLI and library for SAM, BAM, and CRAM"
  homepage "https://github.com/ravishar313/samx"
  version "0.3.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ravishar313/samx/releases/download/v0.3.2/samx-aarch64-apple-darwin.tar.xz"
      sha256 "a505e8f3e67ecee182d163c62aa889fbb55fb452177579979d67ecc53cfd8872"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ravishar313/samx/releases/download/v0.3.2/samx-x86_64-apple-darwin.tar.xz"
      sha256 "fb15cfc2d59d77ccba72d756a7ebbd8093ae871571bbf383db163e59183bece2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ravishar313/samx/releases/download/v0.3.2/samx-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c94473cfc99ae0e6474e2dba3ef142dbf571742287eb78c92734f7c9fe6a9566"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ravishar313/samx/releases/download/v0.3.2/samx-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6ae70196d47016a5d4c97daf3bca58a64cced331d4f09d28fc0f6bfd8115af29"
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
