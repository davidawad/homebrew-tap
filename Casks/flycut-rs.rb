cask "flycut-rs" do
  version "0.3.2"
  sha256 "260ca35fd6f5b7156175e92a57276aaa0cbf20f81f73456ddaeefcc2630cecb4"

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
