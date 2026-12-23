class Forkrock < Formula
  desc "Terminal Git client for reviewing changes across worktrees"
  homepage "https://github.com/mr-lexus/ForkRock"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/mr-lexus/ForkRock/releases/download/v1.1.0/forkrock-v1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "980b5c14958ed1ff8195570567f652d890448f157e35df9f42abd8db5804633d"
    end

    on_intel do
      url "https://github.com/mr-lexus/ForkRock/releases/download/v1.1.0/forkrock-v1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "f311710316c1a92cba34734dcf4c246a11c01d6ce561ccb5ce936d5914b239cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mr-lexus/ForkRock/releases/download/v1.1.0/forkrock-v1.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "456575058a91f8ebe512ac599ef1c7a68169ae7e31b5d68945b9b5084ab98f3b"
    end

    on_intel do
      url "https://github.com/mr-lexus/ForkRock/releases/download/v1.1.0/forkrock-v1.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a701924eae611b63df9a65d97d2f0b55188d097ad2820c80ecaaa3623d50df9a"
    end
  end

  def install
    bin.install "forkrock"
    doc.install "LICENSE", "THIRD_PARTY_NOTICES.md", "README.md", "BUILD.txt"
  end

  test do
    assert_equal "forkrock #{version}", shell_output("#{bin}/forkrock --version").strip
    assert_match "bisect start", shell_output("#{bin}/forkrock --help")
    assert_match "git version", shell_output("#{bin}/forkrock --diagnose")
  end
end
