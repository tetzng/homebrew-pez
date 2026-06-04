class Pez < Formula
  desc "A lockfile-backed plugin manager for fish."
  homepage "https://github.com/tetzng/pez"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/tetzng/pez/releases/download/v0.5.0/pez-aarch64-apple-darwin.tar.xz"
      sha256 "9249f903cc788fd044b806b25b43434cf6af1d957f584ab07bd76a4ec7da5732"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tetzng/pez/releases/download/v0.5.0/pez-x86_64-apple-darwin.tar.xz"
      sha256 "489d22953cfdcecdb43d6ddcf50289c39bbe93bbe4a21037014b97ff8ddc1e3d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/tetzng/pez/releases/download/v0.5.0/pez-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d895fdc4a0ef0c24a914486ea4a57013d9b2193cacb5c0f58539c0f0bf5ff322"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tetzng/pez/releases/download/v0.5.0/pez-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "20d050d23e51ca68133b3599aa310d71ed2d0677d0bfa080928d5ff2110a66cd"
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
