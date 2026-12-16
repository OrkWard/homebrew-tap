cask "selever" do
  os macos: "aarch64-macos", linux: "x86_64-linux"

  version "3.1.0"
  sha256 arm:          "b28a076f0041bb2343c0fa9d71212599241baa2004d385676d49fdad2152e4d6",
         x86_64_linux: "0b38079a3b8b5ff7ce15adae3d6f7fb6f0d194fe097d8932aa273c60b85c9554"

  on_macos do
    depends_on arch: :arm64
  end
  on_linux do
    depends_on arch: :x86_64
  end

  url "https://s3.orkward.dev/selever/release/#{version}/selever-#{version}-#{os}.tar.gz"
  name "selever"
  desc "Install exact toolchains and packages with shell environment updates"
  homepage "https://github.com/orkward/selever"

  livecheck do
    url "https://github.com/orkward/selever.git"
    strategy :git
  end

  binary "selever"

  # Ad-hoc signed and not notarized; this tap is for private use.
  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "selever"], chdir: ".", must_succeed: false
    end
  end
end
