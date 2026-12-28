class Kdt < Formula
  desc "Kubernetes diagnostics, events and logs in a terminal UI"
  homepage "https://github.com/agardenat/kdt"
  version "2.16.0"
  url "https://github.com/agardenat/kdt/releases/download/v2.16.0/kdt-macos-universal.tar.gz"
  sha256 "f26473b98f5c20c3419a711931aa269df66fc42cc1ed801f3e794a4b8dc1fdcf"

  depends_on :macos

  bottle do
    root_url "https://github.com/agardenat/kdt/releases/download/v2.16.0"
    sha256 cellar: :any_skip_relocation, all: "28dafefc1b524a7241f919f095c7e709ad8c06179f25df0bb8ca7be4c51fccba"
  end

  def install
    bin.install "kdt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kdt --version")
  end
end
