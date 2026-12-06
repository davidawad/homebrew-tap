cask "flycut-rs" do
  version "0.4.0"
  sha256 "67839a3798ca1c1f3782c9214086592b8620c82dc03218cee30d144e58ba5008"

  url "https://github.com/davidawad/flycut-rs/releases/download/v#{version}/FlyCut-rs-#{version}-aarch64-apple-darwin.zip"
  name "Flycut-rs"
  desc "Clipboard history bezel: hold a hotkey to cycle, release to paste"
  homepage "https://github.com/davidawad/flycut-rs"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "FlyCut-rs.app"
  binary "#{appdir}/FlyCut-rs.app/Contents/MacOS/flycut-rs"

  # Releases are ad-hoc signed, not notarized.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/FlyCut-rs.app"],
        writable_paths: ["FlyCut-rs.app"], writable_base: :appdir, must_succeed: false
  end

  zap trash: "~/Library/Application Support/flycut-rs"
end
