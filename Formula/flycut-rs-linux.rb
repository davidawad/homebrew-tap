class FlycutRsLinux < Formula
  desc "Clipboard history bezel: hold a hotkey to cycle, release to paste"
  homepage "https://github.com/davidawad/flycut-rs"
  version "0.4.0"
  license "GPL-3.0-or-later"

  on_linux do
    on_intel do
      url "https://github.com/davidawad/flycut-rs/releases/download/v#{version}/flycut-rs-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "366cc381bddc93547862521abd8c26eb4a7caa226eb55d3f1e12f96c10163e0d"
    end
    on_arm do
      url "https://github.com/davidawad/flycut-rs/releases/download/v#{version}/flycut-rs-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d1f5bc4417eb99a6fb7bf267503a340299fb19c404c6d3f1dd9318a5e866da1a"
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
