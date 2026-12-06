class GlabTui < Formula
  desc "Terminal user interface for GitLab and GitHub"
  homepage "https://github.com/rcieri/glab-tui"
  license "MIT"

  depends_on "gh"
  depends_on "glab" => :recommended

  on_macos do
    on_intel do
      url "https://github.com/rcieri/glab-tui/releases/download/v0.10.0/glab-tui-macos-amd64.tar.gz"
      sha256 "200b30e7e0d325f22f12cca3ea11709b2a47a22daaa3b8616f3652fa587ba39c"
    end
    on_arm do
      url "https://github.com/rcieri/glab-tui/releases/download/v0.10.0/glab-tui-macos-arm64.tar.gz"
      sha256 "9dd30a2bfceb475ffac2863ee52713eb7e6d9fe22e75b1f85d04d55cf43e7457"
    end
  end

  # Fully static musl builds: run on any Linux distro regardless of glibc
  # version, matching Homebrew's minimum glibc support baseline.
  on_linux do
    on_intel do
      url "https://github.com/rcieri/glab-tui/releases/download/v0.10.0/glab-tui-linux-amd64-musl.tar.gz"
      sha256 "01d211d1855536136df96a76062530dc08a5582498b53b556d69d8283110017e"
    end
    on_arm do
      url "https://github.com/rcieri/glab-tui/releases/download/v0.10.0/glab-tui-linux-arm64-musl.tar.gz"
      sha256 "51bc7262efbf0d36034d498cad489401e514f0c795f35455c15fe68b8680cc3b"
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
