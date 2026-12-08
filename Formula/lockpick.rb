# Homebrew formula for lockpick. Rendered by packaging/render.sh at release
# time and pushed to github.com/lockpickhq/homebrew-tap as Formula/lockpick.rb.
#   brew install lockpickhq/tap/lockpick
class Lockpick < Formula
  desc "Security scanner for AI-built apps: finds, proves and fixes the holes"
  homepage "https://getlockpick.com"
  version "0.3.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.3.0/lockpick-aarch64-apple-darwin.tar.gz"
      sha256 "bc1759241f5c8da83bd9a8f49ec239ce92735c41c4c3b133b4619a4f4b3b8653"
    end
    on_intel do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.3.0/lockpick-x86_64-apple-darwin.tar.gz"
      sha256 "67327ff037a50f3e224cbd7334b86e6a0f64b57dfdf59250b3474d89eb58b39b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.3.0/lockpick-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c057593ed87bc05e64f6abc90e743c5ba164f298a19145cd05dcdaceedb0566d"
    end
    on_intel do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.3.0/lockpick-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6db153efbaeaf61a93a87533e76375d04de8fc650f7d728e3c2904f8e972cb94"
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
