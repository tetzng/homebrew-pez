class Pez < Formula
  desc "Lockfile-backed plugin manager for fish"
  homepage "https://github.com/tetzng/pez"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tetzng/pez/releases/download/v0.7.0/pez-aarch64-apple-darwin.tar.xz"
      sha256 "d5dd31cc15edf54552c1f109c25d2be2e4b565ce115dadc9140106d20b5d81aa"
    end
    on_intel do
      url "https://github.com/tetzng/pez/releases/download/v0.7.0/pez-x86_64-apple-darwin.tar.xz"
      sha256 "9bf0e937d122b224928862e64aea5ad94ba9a2bba7654243f073b6cff102ce3d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tetzng/pez/releases/download/v0.7.0/pez-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3bc67e67ed5078a5afa6e435c7dea84183ad599472d8297499b65acfe693891c"
    end
    on_intel do
      url "https://github.com/tetzng/pez/releases/download/v0.7.0/pez-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "59b03221403d847b22ee5cec6e164c162902bd6384e4198f7115ca701ef50c5b"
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
