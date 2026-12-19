class Metis < Formula
  desc "Coding agent CLI with an inline terminal UI"
  homepage "https://s3.orkward.dev/src/"
  # Private repo, `git archive` of git.lan:gx, served next to the bottles.
  url "https://s3.orkward.dev/src/metis-1.0.0.tar.gz"
  sha256 "f7bbba22c00eb98e17b46b497074673bd4bea0079ec510faccd352d3b9cb681a"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-X metis/coding.Version=v#{version}")
  end

  test do
    assert_match "continue the latest session", shell_output("#{bin}/metis --help 2>&1")
  end
end
