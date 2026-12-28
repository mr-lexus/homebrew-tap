class ForkrockBeta < Formula
  desc "Preview of the ForkRock terminal Git client for Apple Silicon"
  homepage "https://github.com/mr-lexus/ForkRock"
  url "https://github.com/mr-lexus/ForkRock/releases/download/v1.3.0-beta.1/forkrock-v1.3.0-beta.1-aarch64-apple-darwin.tar.gz"
  sha256 "330f3b0abb31d4c3ac3b6d8091656c9fc5750c4810a5285e186a82debafbfe81"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on "git"
  depends_on macos: :sequoia

  def install
    libexec.install "forkrock"
    # Stable releases can drop newer fields when rewriting the project registry.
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
