class Kdt < Formula
  desc "Kubernetes diagnostics, events and logs in a terminal UI"
  homepage "https://github.com/agardenat/kdt"
  version "2.14.1"
  url "https://github.com/agardenat/kdt/releases/download/v2.14.1/kdt-macos-universal.tar.gz"
  sha256 "631cf0d0058deb123b4a9ba8484b42e8dae385e0fe49d45e3db0b1a1ae8b7d5d"

  depends_on :macos

  bottle do
    root_url "https://github.com/agardenat/kdt/releases/download/v2.14.1"
    sha256 cellar: :any_skip_relocation, all: "b88189960a938929e69d2dc5771f72461a04d25e8e368910602accaa050cf126"
  end

  def install
    bin.install "kdt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kdt --version")
  end
end
