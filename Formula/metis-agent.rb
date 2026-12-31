class MetisAgent < Formula
  desc "Coding agent CLI with an inline terminal UI"
  homepage "https://s3.orkward.dev/src/"
  # Private repo, `git archive` of git.lan:gx, served next to the bottles.
  url "https://s3.orkward.dev/src/metis-1.1.1.tar.gz"
  sha256 "35516edcbca65654a13fe0958063b72385a65043353719d86ad4a520e0813f5b"

  bottle do
    root_url "https://s3.orkward.dev/bottles"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "5e0e7794bd0075eaada635216358787c9d0a646ac0c0f303efa08115ca84ca60"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "9f8b77dd73d6a21758d7e3144aac3b0edde205d8f37b2e04838bcc845eaa2229"
  end

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"metis", ldflags: "-X metis/coding.Version=v#{version}")
  end

  test do
    assert_match "continue the latest session", shell_output("#{bin}/metis --help 2>&1")
  end
end
