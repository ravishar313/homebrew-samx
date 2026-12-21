class Samx < Formula
  desc "samtools-compatible CLI and library for SAM, BAM, and CRAM"
  homepage "https://github.com/ravishar313/samx"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ravishar313/samx/releases/download/v0.3.1/samx-aarch64-apple-darwin.tar.xz"
      sha256 "ac632f93db6507a5a48f06ad9dd4522741941467e9fa9c650bef9c4dc78b98a9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ravishar313/samx/releases/download/v0.3.1/samx-x86_64-apple-darwin.tar.xz"
      sha256 "81fc840f638432ca6f39830427c5fbc0370b370e1d54b7fee35be7824012829c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ravishar313/samx/releases/download/v0.3.1/samx-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d57266cbb880b35d4f47e31bef4f59514c3071b01e7a48fdeb4a33ac27cda2e7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ravishar313/samx/releases/download/v0.3.1/samx-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "88fb9d4cd0de00a7771dde457c64fd63a2bb75302626fd0ce3504753d0206d97"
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
