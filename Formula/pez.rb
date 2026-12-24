class Pez < Formula
  desc "Lockfile-backed plugin manager for fish"
  homepage "https://github.com/tetzng/pez"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tetzng/pez/releases/download/v0.5.1/pez-aarch64-apple-darwin.tar.xz"
      sha256 "6d857195912f071cbea2b2e78beba835d6500aa3f0b43f074a64371a9bd20687"
    end
    on_intel do
      url "https://github.com/tetzng/pez/releases/download/v0.5.1/pez-x86_64-apple-darwin.tar.xz"
      sha256 "634431ec6f9d5e24072cde2d094fc04b12e1b103cb95876e541f4e41ee57c574"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tetzng/pez/releases/download/v0.5.1/pez-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "dd179594395e32201c71bf987ce8c3d4628f1302f7f9b74c8f342a60db4c5344"
    end
    on_intel do
      url "https://github.com/tetzng/pez/releases/download/v0.5.1/pez-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0602afd31a6b070d711e72937854e1ed7fc44db692592457a3f4a4a5c0455e53"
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
