class Samx < Formula
  desc "samtools-compatible CLI and library for SAM, BAM, and CRAM"
  homepage "https://github.com/ravishar313/samx"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ravishar313/samx/releases/download/v0.3.0/samx-aarch64-apple-darwin.tar.xz"
      sha256 "ab2bbbf3ad4afe41d0cf6cc2c59baf60a051404ab89530aa0195482b849c5250"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ravishar313/samx/releases/download/v0.3.0/samx-x86_64-apple-darwin.tar.xz"
      sha256 "fb29652dd32398dfa44a8ddc1b117bcbfddf9f4e4d7f4b4c44df048ecfe89daf"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ravishar313/samx/releases/download/v0.3.0/samx-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "31763098ed44e0c2d25a3125903841fe0fe23e2c06e877b4f4fd7b3f6cb6fef2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ravishar313/samx/releases/download/v0.3.0/samx-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ff4388a2f8ae365909856bc16a9bfa887a8b2686da68a728654ddb3318d0b5f5"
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
