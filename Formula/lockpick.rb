# Homebrew formula for lockpick. Rendered by packaging/render.sh at release
# time and pushed to github.com/lockpickhq/homebrew-tap as Formula/lockpick.rb.
#   brew install lockpickhq/tap/lockpick
class Lockpick < Formula
  desc "Security scanner for AI-built apps: finds, proves and fixes the holes"
  homepage "https://getlockpick.com"
  version "0.1.1"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.1.1/lockpick-aarch64-apple-darwin.tar.gz"
      sha256 "91a4a8fe960bdeaea98c0b3ecd11bc03b0d9e1b617f43d59f4873d19e1117705"
    end
    on_intel do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.1.1/lockpick-x86_64-apple-darwin.tar.gz"
      sha256 "2906fa0305f4d0a77f189e13093fea728ad7f1d6690fb952285b6acb8f35be76"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.1.1/lockpick-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ffd9e614566663605872d59fff6038fa0b7387e520035e041779a80f9d006b8c"
    end
    on_intel do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.1.1/lockpick-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d527897bb6b8190a5daa9c760065b97fd003280ad7cf139a630f6dbc087848e0"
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
