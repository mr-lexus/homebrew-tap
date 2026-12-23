class Forkrock < Formula
  desc "Terminal Git client for reviewing changes across worktrees"
  homepage "https://github.com/mr-lexus/ForkRock"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/mr-lexus/ForkRock/releases/download/v1.2.0/forkrock-v1.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "906c190c960bc036c0eb54bc9eff233ce64fe3f972d95a06707ffc21f0bee337"
    end

    on_intel do
      url "https://github.com/mr-lexus/ForkRock/releases/download/v1.2.0/forkrock-v1.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "81d3e59539c69efb711c8b7bae8207536735ee758ba8d90e6040656eb11d16bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mr-lexus/ForkRock/releases/download/v1.2.0/forkrock-v1.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "980a7502c059f550230946505b279ab2001ce8b3f4e35fb7481bd052d5de1496"
    end

    on_intel do
      url "https://github.com/mr-lexus/ForkRock/releases/download/v1.2.0/forkrock-v1.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "da07e38b8bb8746fe919f8a64da022cf59987d78a66414a65cc179cb95dd0de9"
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
