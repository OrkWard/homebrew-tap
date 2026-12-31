class MetisAgent < Formula
  desc "Coding agent CLI with an inline terminal UI"
  homepage "https://s3.orkward.dev/src/"
  # Private repo, `git archive` of git.lan:gx, served next to the bottles.
  url "https://s3.orkward.dev/src/metis-1.1.0.tar.gz"
  sha256 "e803be1b135f2d8cb2a432b284328ebac8ade9ce73085777961d48cd01b5ec7f"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"metis", ldflags: "-X metis/coding.Version=v#{version}")
  end

  test do
    assert_match "continue the latest session", shell_output("#{bin}/metis --help 2>&1")
  end
end
