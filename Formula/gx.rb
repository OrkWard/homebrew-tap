class Gx < Formula
  desc "Coding agent CLI with an inline terminal UI"
  homepage "https://s3.orkward.dev/src/"
  # Private repo, `git archive` of git.lan:gx, served next to the bottles.
  url "https://s3.orkward.dev/src/gx-0.3.19.tar.gz"
  sha256 "13ee7cc49e9ab26e2a5d1e4962babc944b9bcc75d0ddf72b1789c203a98f6f5b"

  bottle do
    root_url "https://s3.orkward.dev/bottles"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "696ab2cb25c8059103243108094cf2ee7747b16a90fd9aa14e4a8963d8fedc89"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "3a774d09b443d558be254ca4468887d2dfa05d4e20b73f6c8fbb2aae983bfe36"
  end

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-X fx/coding.Version=v#{version}")
  end

  test do
    assert_match "continue the latest session", shell_output("#{bin}/gx --help 2>&1")
  end
end
