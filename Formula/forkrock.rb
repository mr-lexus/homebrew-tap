class Forkrock < Formula
  desc "Terminal Git client for reviewing changes across worktrees"
  homepage "https://github.com/mr-lexus/ForkRock"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/mr-lexus/ForkRock/releases/download/v1.3.0/forkrock-v1.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "0d57b7bf797502488f0f38fa61c294a97f6e492eae151970a68b8e90f4366e85"
    end

    on_intel do
      url "https://github.com/mr-lexus/ForkRock/releases/download/v1.3.0/forkrock-v1.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "5fa8e4fd0cf38a4d4d9e48aee397d508bf0e2af113a1d499863f50c8c051149a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mr-lexus/ForkRock/releases/download/v1.3.0/forkrock-v1.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1979975dbab09d15d351423f84d224cf7d53426115055556ed9b4cdc41adf521"
    end

    on_intel do
      url "https://github.com/mr-lexus/ForkRock/releases/download/v1.3.0/forkrock-v1.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fd060ff2fe274acf312bade8f11e3ce0811d029bd08994dc76023f8086876cca"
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
