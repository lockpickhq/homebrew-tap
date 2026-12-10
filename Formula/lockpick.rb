# Homebrew formula for lockpick. Rendered by packaging/render.sh at release
# time and pushed to github.com/lockpickhq/homebrew-tap as Formula/lockpick.rb.
#   brew install lockpickhq/tap/lockpick
class Lockpick < Formula
  desc "Security scanner for AI-built apps: finds, proves and fixes the holes"
  homepage "https://getlockpick.com"
  version "0.3.1"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.3.1/lockpick-aarch64-apple-darwin.tar.gz"
      sha256 "99a8ae2044ec1ed7930feb5857eb4f34d12b0857c249349a806f3065910a4e96"
    end
    on_intel do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.3.1/lockpick-x86_64-apple-darwin.tar.gz"
      sha256 "b8f57336823cf2c1a51e7e1d31a98588fb2ae38e97ddf4a9115cacf72d08ac61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.3.1/lockpick-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cc64a0693f8af0ba8962169467826fb0e191a41f1c01b1268df0977d533ec66f"
    end
    on_intel do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.3.1/lockpick-x86_64-unknown-linux-musl.tar.gz"
      sha256 "81948c1e39896c49c06f4f7da60cbe57d0618a8e2e74c63626ed068341f818b4"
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
