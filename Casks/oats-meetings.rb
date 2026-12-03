# Homebrew cask for Oats Meetings. Filled by ci/make-cask.sh; lives in the tap as Casks/oats-meetings.rb.
cask "oats-meetings" do
  version "0.4.0"
  on_arm do
    sha256 "17983eee62e059080c36fc529b0705a9d9db70146b21bd50af95adca0b650774"

    url "https://github.com/davidawad/oats-meetings-rs/releases/download/v#{version}/Oats-Meetings-#{version}-arm64.zip"
  end
  on_intel do
    sha256 "686415ec38787209a3e4725582b5330672b1bb27bc81af836ca9b3e5a5bc1b4a"

    url "https://github.com/davidawad/oats-meetings-rs/releases/download/v#{version}/Oats-Meetings-#{version}-x86_64.zip"
  end

  name "Oats Meetings"
  desc "Local meeting recorder and transcriber"
  homepage "https://github.com/davidawad/oats-meetings-rs"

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
