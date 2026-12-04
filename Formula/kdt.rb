class Kdt < Formula
  desc "Kubernetes diagnostics, events and logs in a terminal UI"
  homepage "https://github.com/agardenat/kdt"
  version "2.14.0"
  url "https://github.com/agardenat/kdt/releases/download/v2.14.0/kdt-macos-universal.tar.gz"
  sha256 "877b28009a306f8c2b1fc144481d37ccd4ee8fc10ed3e5b9444498468f0b15fc"

  depends_on :macos

  bottle do
    root_url "https://github.com/agardenat/kdt/releases/download/v2.14.0"
    sha256 cellar: :any_skip_relocation, all: "0b05a93f6cf47daec5349c108fcd3c4e5f5de7c87818a7cfc0fb4932a8a8197a"
  end

  def install
    bin.install "kdt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kdt --version")
  end
end
