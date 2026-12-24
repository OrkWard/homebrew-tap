class Metis < Formula
  desc "Coding agent CLI with an inline terminal UI"
  homepage "https://s3.orkward.dev/src/"
  # Private repo, `git archive` of git.lan:gx, served next to the bottles.
  url "https://s3.orkward.dev/src/metis-1.1.0.tar.gz"
  sha256 "e803be1b135f2d8cb2a432b284328ebac8ade9ce73085777961d48cd01b5ec7f"

  bottle do
    root_url "https://s3.orkward.dev/bottles"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "8c2954de37938d26909fdc63c8ada4ad37c69172ffa7bf760bbe3f7f0db937fb"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "dba674f5bb3d351268b7b4bc1e12e4b562d7849b2b1df82ef7cb0e6e99a3ed59"
  end

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-X metis/coding.Version=v#{version}")
  end

  test do
    assert_match "continue the latest session", shell_output("#{bin}/metis --help 2>&1")
  end
end
