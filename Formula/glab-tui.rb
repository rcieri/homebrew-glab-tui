class GlabTui < Formula
  desc "Terminal user interface for GitLab and GitHub"
  homepage "https://github.com/rcieri/glab-tui"
  license "MIT"

  depends_on "gh"
  depends_on "glab" => :recommended

  on_macos do
    on_intel do
      url "https://github.com/rcieri/glab-tui/releases/download/v0.9.4/glab-tui-macos-amd64.tar.gz"
      sha256 "f8e1540daf13c05ddc7af946fdff6f57699171525dfe01807faca095fb0f01e0"
    end
    on_arm do
      url "https://github.com/rcieri/glab-tui/releases/download/v0.9.4/glab-tui-macos-arm64.tar.gz"
      sha256 "8ac3df73e6aa435355ae10c179cc6945213625e65be936d3cfaec2f543807b2b"
    end
  end

  # Fully static musl builds: run on any Linux distro regardless of glibc
  # version, matching Homebrew's minimum glibc support baseline.
  on_linux do
    on_intel do
      url "https://github.com/rcieri/glab-tui/releases/download/v0.9.4/glab-tui-linux-amd64-musl.tar.gz"
      sha256 "17883105ad64bbff7e7c21db5f50b7bf605e99b72eb9e4fa605b6c8e09fb4e23"
    end
    on_arm do
      url "https://github.com/rcieri/glab-tui/releases/download/v0.9.4/glab-tui-linux-arm64-musl.tar.gz"
      sha256 "4c47372e2db53df956f199e9e400a271d3e8dc55a56d1a468e4c6116dbd11911"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "glab-tui"
  end

  test do
    system "#{bin}/glab-tui", "--help"
  end
end
