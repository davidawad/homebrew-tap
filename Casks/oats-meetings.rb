# Homebrew cask for Oats Meetings. Filled by ci/make-cask.sh; lives in the tap as Casks/oats-meetings.rb.
cask "oats-meetings" do
  version "0.3.0"
  sha256 "94d507a14cae175423a92d48f74266752fc65ed7afaf5c383a9f80f4c6e2baa0"

  url "https://github.com/davidawad/oats-meetings-rs/releases/download/v#{version}/Oats-Meetings-#{version}-arm64.zip"
  name "Oats Meetings"
  desc "Local meeting recorder and transcriber"
  homepage "https://github.com/davidawad/oats-meetings-rs"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Oats Meetings.app"
  binary "#{appdir}/Oats Meetings.app/Contents/MacOS/oats-meetings-rs", target: "oats"

  # The app is ad-hoc signed, not notarized: without this macOS quarantines a downloaded copy.
  # Remove once releases are notarized with a Developer ID.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Oats Meetings.app"],
        writable_paths: ["Oats Meetings.app"], writable_base: :appdir, must_succeed: false
  end

  zap trash: [
    "~/.config/oats-meetings-rs",
    "~/Library/Application Support/oats-meetings-rs",
  ]
end
