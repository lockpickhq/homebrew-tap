# Homebrew formula for lockpick. Rendered by packaging/render.sh at release
# time and pushed to github.com/lockpickhq/homebrew-tap as Formula/lockpick.rb.
#   brew install lockpickhq/tap/lockpick
class Lockpick < Formula
  desc "Security scanner for AI-built apps: finds, proves and fixes the holes"
  homepage "https://getlockpick.com"
  version "0.5.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.5.0/lockpick-aarch64-apple-darwin.tar.gz"
      sha256 "d892c9e4c93a3773e2b714d9045cf4e6c0e3c375e8952e5664fe19f4395eaed2"
    end
    on_intel do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.5.0/lockpick-x86_64-apple-darwin.tar.gz"
      sha256 "e8e08565b78f4e9fc4792f10a09188158da6daf446b23c164135002bc5860a6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.5.0/lockpick-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e4ca3e5d259ad227a3628ea6e58e609f3c01bfe7bee4a6d891caaaf49968123e"
    end
    on_intel do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.5.0/lockpick-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6038f7a812ce52c93cf3143accca12f5f9fd7ad7d58fb2ffabcca8a13a8afad3"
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
