class Kdt < Formula
  desc "Kubernetes diagnostics, events and logs in a terminal UI"
  homepage "https://github.com/agardenat/kdt"
  version "2.15.0"
  url "https://github.com/agardenat/kdt/releases/download/v2.15.0/kdt-macos-universal.tar.gz"
  sha256 "07530ed277c8b352cdbfec8556d6f05607dc0fa35a58cbd89b0e76a1ac8da67c"

  depends_on :macos

  bottle do
    root_url "https://github.com/agardenat/kdt/releases/download/v2.15.0"
    sha256 cellar: :any_skip_relocation, all: "139e445ff007f3956dede413c6da4950d51a571e603ceae365b9a98a88643342"
  end

  def install
    bin.install "kdt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kdt --version")
  end
end
