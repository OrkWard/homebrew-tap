class Gx < Formula
  desc "Coding agent CLI with an inline terminal UI"
  homepage "https://s3.orkward.dev/src/"
  # Private repo, `git archive` of git.lan:gx, served next to the bottles.
  url "https://s3.orkward.dev/src/gx-0.3.20.tar.gz"
  sha256 "e996895948b7efdf74ae57f927233022fd8983d1ae115a77449a0140f55e02e2"

  bottle do
    root_url "https://s3.orkward.dev/bottles"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "9a20c2abffbe8709422c0cbf294235fae64d5a3f24e7486fceaeb89d8d6f8185"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2ac42652bac8f67a1de4b1bc740c6a1b6da553b4f3dad5f3888f95f42467dbcd"
  end

  deprecate! date: "2026-12-19", because: "has been renamed to metis-agent", replacement_formula: "metis-agent"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-X fx/coding.Version=v#{version}")
  end

  test do
    assert_match "continue the latest session", shell_output("#{bin}/gx --help 2>&1")
  end
end
