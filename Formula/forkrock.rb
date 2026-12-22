class Forkrock < Formula
  desc "Terminal Git client with worktree history and regression search"
  homepage "https://github.com/mr-lexus/ForkRock"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/mr-lexus/ForkRock/releases/download/v1.0.0/forkrock-v1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "7c42947f75e44eff3344fb67f42fa95404469c0ced6698b5b16e7118f3ac3a4c"
    end

    on_intel do
      url "https://github.com/mr-lexus/ForkRock/releases/download/v1.0.0/forkrock-v1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "917105e3905fe7d7c9569b6a7bd858e50ac4d8c02e19b8ac2a1b828f0aa73c9e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mr-lexus/ForkRock/releases/download/v1.0.0/forkrock-v1.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8f1d725298e3dcde80fe12927ba6c86b9acd42f7cfcfcdc7e5d7bbf1f3cf5666"
    end

    on_intel do
      url "https://github.com/mr-lexus/ForkRock/releases/download/v1.0.0/forkrock-v1.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0669ff456a6bc9424ca9ad42934306b3c227a558f63e6d2edb9c5eeeb4e5e0f7"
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
