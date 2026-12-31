class MetisAgent < Formula
  desc "Coding agent CLI with an inline terminal UI"
  homepage "https://s3.orkward.dev/src/"
  # Private repo, `git archive` of git.lan:gx, served next to the bottles.
  url "https://s3.orkward.dev/src/metis-1.1.2.tar.gz"
  sha256 "6528ecc24168fd43ec4cd3dd386b7dfc6bea85b7b2983b9a3189bff58f5c5362"

  bottle do
    root_url "https://s3.orkward.dev/bottles"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "7f07803c4632da19450a4965d07b3b3c9426f0cb692c1af062b688f1ed4d4ef0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e122b21eb247703791b5b5319550e54c94cb87f63fda5eb0672cf2df8c692dc0"
  end

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"metis", ldflags: "-X metis/coding.Version=v#{version}")
  end

  test do
    assert_match "continue the latest session", shell_output("#{bin}/metis --help 2>&1")
  end
end
