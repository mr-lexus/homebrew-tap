class ForkrockBeta < Formula
  desc "Terminal Git client with a separate beta profile on Apple Silicon"
  homepage "https://github.com/mr-lexus/ForkRock"
  url "https://github.com/mr-lexus/ForkRock/releases/download/v1.3.0/forkrock-v1.3.0-aarch64-apple-darwin.tar.gz"
  sha256 "0d57b7bf797502488f0f38fa61c294a97f6e492eae151970a68b8e90f4366e85"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on "git"
  depends_on macos: :sequoia

  def install
    libexec.install "forkrock"
    state = "${FORKROCK_STATE_DIR:-$HOME/Library/Application Support/forkrock-beta}"
    (bin/"forkrock-beta").write_env_script libexec/"forkrock", FORKROCK_STATE_DIR: state
    doc.install "LICENSE", "THIRD_PARTY_NOTICES.md", "README.md", "BUILD.txt"
  end

  test do
    assert_equal "forkrock #{version}", shell_output("#{bin}/forkrock-beta --version").strip
    assert_match "bisect start", shell_output("#{bin}/forkrock-beta --help")
    assert_match "git version", shell_output("#{bin}/forkrock-beta --diagnose")
  end
end
