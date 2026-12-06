class FlycutRsLinux < Formula
  desc "Clipboard history bezel: hold a hotkey to cycle, release to paste"
  homepage "https://github.com/davidawad/flycut-rs"
  version "0.3.2"
  license "GPL-3.0-or-later"

  on_linux do
    on_intel do
      url "https://github.com/davidawad/flycut-rs/releases/download/v#{version}/flycut-rs-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d5577732985a4ef99879806a10ac361fca1cee145ab1a2d43d375ca930290db"
    end
    on_arm do
      url "https://github.com/davidawad/flycut-rs/releases/download/v#{version}/flycut-rs-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "088da90a7c8a28a31eb4de4c3e505e485e3a9784598a25b6cf8cbbd3f04e5b53"
    end
  end

  depends_on :linux

  def install
    bin.install "flycut-rs"
  end

  service do
    run [opt_bin/"flycut-rs", "daemon"]
    keep_alive true
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flycut-rs --version")
  end
end
