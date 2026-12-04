class Selever < Formula
  desc "Install exact toolchains and packages with shell environment updates"
  homepage "https://github.com/orkward/selever"
  url "https://github.com/orkward/selever.git", using: :git, tag: "v3.0.0",
                                                revision: "0c87f24f6a5f79a55e0aa9f2899dd0f856c19687"
  license "MIT"
  head "https://github.com/orkward/selever.git", using: :git, branch: "master"

  bottle do
    root_url "https://s3.orkward.dev/bottles"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "1a5b7b40b4ab7ce2f2f4c14ff216b9a106c312d917f5290699ad2d4bc878eb75"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "ed3c2b9d37e6cca93b0a9da7bc37846cec9c52566dadf6645834b037d14bb655"
  end

  depends_on arch: :arm64
  depends_on :macos

  # Homebrew's zig is too old; build with the 0.18 dev toolchain selever targets.
  resource "zig" do
    url "https://ziglang.org/builds/zig-aarch64-macos-0.18.0-dev.1399+c621b773a.tar.xz"
    sha256 "a0b4c2ae5e04844563f05b4b1aa1a03392704fc2e1c719aea8fe774f6f085409"
  end

  def install
    resource("zig").stage { (buildpath/"zig").install Dir["*"] }
    ENV["ZIG_GLOBAL_CACHE_DIR"] = buildpath/".zig-global-cache"
    system buildpath/"zig/zig", "build", "-Doptimize=ReleaseSafe",
           "--prefix", prefix, "--cache-dir", buildpath/".zig-cache"
  end

  test do
    assert_match "selever install", shell_output("#{bin}/selever --help")
  end
end
