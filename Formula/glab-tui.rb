class GlabTui < Formula
  desc "Terminal user interface for GitLab and GitHub"
  homepage "https://github.com/rcieri/glab-tui"
  license "MIT"

  depends_on "gh"
  depends_on "glab" => :recommended

  on_macos do
    on_intel do
      url "https://github.com/rcieri/glab-tui/releases/download/v0.9.5/glab-tui-macos-amd64.tar.gz"
      sha256 "f7254e9e31399523459364e9a20562f02c9d6d7cab5852bd62f71e394ce95009"
    end
    on_arm do
      url "https://github.com/rcieri/glab-tui/releases/download/v0.9.5/glab-tui-macos-arm64.tar.gz"
      sha256 "a95dbbb7fa7d129b5f27737332100e2ff520a69e5b88256d97aa7b5c6b20987d"
    end
  end

  # Fully static musl builds: run on any Linux distro regardless of glibc
  # version, matching Homebrew's minimum glibc support baseline.
  on_linux do
    on_intel do
      url "https://github.com/rcieri/glab-tui/releases/download/v0.9.5/glab-tui-linux-amd64-musl.tar.gz"
      sha256 "9a10a8225f3f16d866047a3f304b1161143f81a0d50097ccc7e99c9a8002b869"
    end
    on_arm do
      url "https://github.com/rcieri/glab-tui/releases/download/v0.9.5/glab-tui-linux-arm64-musl.tar.gz"
      sha256 "0ea9102af7a2135f4fc252613a897ae92f6c0983b2e05f6a77e51063adca7345"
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
