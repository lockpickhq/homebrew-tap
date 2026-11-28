# Homebrew formula for lockpick. Rendered by packaging/render.sh at release
# time and pushed to github.com/lockpickhq/homebrew-tap as Formula/lockpick.rb.
#   brew install lockpickhq/tap/lockpick
class Lockpick < Formula
  desc "Security scanner for AI-built apps: finds, proves and fixes the holes"
  homepage "https://getlockpick.com"
  version "0.1.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.1.0/lockpick-aarch64-apple-darwin.tar.gz"
      sha256 "f4a791e759d939564fe6bcbbbdc0d3ebceba0d68c37a7f8ab982afea78952ba3"
    end
    on_intel do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.1.0/lockpick-x86_64-apple-darwin.tar.gz"
      sha256 "4f5feec6902b4fbceb3dcf8cf99089b081dd3ad3c4bd5c461053c1f2515ea401"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.1.0/lockpick-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ed6ff31fb73718aa9340f9c8f1ef9b6e561557a129a0dd0e8a5a78ac6287c487"
    end
    on_intel do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.1.0/lockpick-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6bf4d55a46a989af36e168fb1f324a7019edb971d25a2dc9c11a8bde7299b864"
    end
  end

  def install
    bin.install "lockpick"
  end

  test do
    assert_equal "lockpick #{version}", shell_output("#{bin}/lockpick --version").strip
    (testpath/"app/package.json").write('{ "name": "app" }')
    system bin/"lockpick", "scan", testpath/"app", "--fail-on", "none"
  end
end
