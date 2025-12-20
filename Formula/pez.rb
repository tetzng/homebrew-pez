class Pez < Formula
  desc "A Rust-based plugin manager for fish."
  homepage "https://github.com/tetzng/pez"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/tetzng/pez/releases/download/v0.4.0/pez-aarch64-apple-darwin.tar.xz"
      sha256 "1f3b69aa6643a388f6fce8c1d0d1ca007c6867fc4c4cc9bf613c40b84df7786e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tetzng/pez/releases/download/v0.4.0/pez-x86_64-apple-darwin.tar.xz"
      sha256 "b1e85e1d4c33063260908697d235615328b169bf2ea42f2de415e26d03d3d51a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/tetzng/pez/releases/download/v0.4.0/pez-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a60a6f49ffb5052ec021ca5a158f4ae3fae3efac3c9031136fe698540f3ce8bb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tetzng/pez/releases/download/v0.4.0/pez-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d2e905091aaffd8eaab419123b2cc274f3249fc63cb30583665c8b7fd82c5f5b"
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
