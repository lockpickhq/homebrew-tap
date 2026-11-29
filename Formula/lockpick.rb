# Homebrew formula for lockpick. Rendered by packaging/render.sh at release
# time and pushed to github.com/lockpickhq/homebrew-tap as Formula/lockpick.rb.
#   brew install lockpickhq/tap/lockpick
class Lockpick < Formula
  desc "Security scanner for AI-built apps: finds, proves and fixes the holes"
  homepage "https://getlockpick.com"
  version "0.1.2"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.1.2/lockpick-aarch64-apple-darwin.tar.gz"
      sha256 "8b3d27535ffd96ecc5b6a6251e101f6f97e31793219ddc3f263ce902a5bc26d8"
    end
    on_intel do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.1.2/lockpick-x86_64-apple-darwin.tar.gz"
      sha256 "cfe9f4aed63722a5e8a64f2730607c0ac1935984c730b3a8461312360c2a6c38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.1.2/lockpick-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e443bef120d132e6bc03fe1c0b070666e86fffc95b5ecd5b4d9116a773809508"
    end
    on_intel do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.1.2/lockpick-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0804a22cb62d191e774991bcb5a8701fd884158a157a6c44544bccfbb0a520de"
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
