class Pez < Formula
  desc "A Rust-based plugin manager for fish."
  homepage "https://github.com/tetzng/pez"
  version "0.4.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/tetzng/pez/releases/download/v0.4.2/pez-aarch64-apple-darwin.tar.xz"
      sha256 "1a40e7ad068fb98c91842c21d3096e932121dae6732be9f90d05b4d412b5c97a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tetzng/pez/releases/download/v0.4.2/pez-x86_64-apple-darwin.tar.xz"
      sha256 "d4c3db5eab9829398876b1b125e71b64e1a7bc3ad6c1d5c9a392048539e2f7fd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/tetzng/pez/releases/download/v0.4.2/pez-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c1a4f2aeacab3281564d135f973f93791e2b153d099aa09d00c4d58237e4174e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tetzng/pez/releases/download/v0.4.2/pez-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "af5c49d0b85c59305fe28e50c3336052df3c3c9e646c54eec196d5fcaa5d1cd5"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-pc-windows-gnu":            {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-pc-windows-gnu":             {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
  }.freeze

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
    bin.install "pez" if OS.mac? && Hardware::CPU.arm?
    bin.install "pez" if OS.mac? && Hardware::CPU.intel?
    bin.install "pez" if OS.linux? && Hardware::CPU.arm?
    bin.install "pez" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
