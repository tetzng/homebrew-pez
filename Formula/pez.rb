class Pez < Formula
  desc "Lockfile-backed plugin manager for fish"
  homepage "https://github.com/tetzng/pez"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tetzng/pez/releases/download/v0.6.0/pez-aarch64-apple-darwin.tar.xz"
      sha256 "6e7def16b15a3b77ea5c3f88c89733715495877ad15bb82fa1e175268b1b07f3"
    end
    on_intel do
      url "https://github.com/tetzng/pez/releases/download/v0.6.0/pez-x86_64-apple-darwin.tar.xz"
      sha256 "5d2b4e8b0e768afd1ca39a616e2b26e85e1f9e15fcf9b24454a915db5237c295"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tetzng/pez/releases/download/v0.6.0/pez-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "961157dd19962d6c3b7c4f163b5e29e40e8a0be9d2292821b43ad40403c4bdaf"
    end
    on_intel do
      url "https://github.com/tetzng/pez/releases/download/v0.6.0/pez-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1c88ce34ece3ad8a5e9870242083baab0fc48526838f81a69ec5787639df4d53"
    end
  end

  def install
    bin.install "pez"
    generate_completions_from_executable(bin/"pez", "completions", shells: [:fish])
  end

  test do
    assert_equal "pez #{version}", shell_output("#{bin}/pez --version").strip
    assert_match "complete -c pez", (fish_completion/"pez.fish").read
  end
end
