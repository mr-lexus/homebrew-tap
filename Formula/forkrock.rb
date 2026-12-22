class Forkrock < Formula
  desc "Terminal Git client with worktree history and regression search"
  homepage "https://github.com/mr-lexus/ForkRock"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/mr-lexus/ForkRock/releases/download/v1.0.0/forkrock-v1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "3eaf2d377cb3bc2b06522dcff98fcdad08cd52cf0b6bc58542f43416f38f688f"
    end

    on_intel do
      url "https://github.com/mr-lexus/ForkRock/releases/download/v1.0.0/forkrock-v1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "aab7afae159baa3e4d53e6363879e03a0ecd6c5965cbd5ab36ebe3fa1d3b5202"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mr-lexus/ForkRock/releases/download/v1.0.0/forkrock-v1.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0fc4a390a084707b3326fb42c6ef804461359912dc3781e86a675aa8423070f9"
    end

    on_intel do
      url "https://github.com/mr-lexus/ForkRock/releases/download/v1.0.0/forkrock-v1.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f15507bc47e205dfd24af7ecb5caab7bd36d2847fed870a05c36f6384cd271ba"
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
