# Homebrew formula for lockpick. Rendered by packaging/render.sh at release
# time and pushed to github.com/lockpickhq/homebrew-tap as Formula/lockpick.rb.
#   brew install lockpickhq/tap/lockpick
class Lockpick < Formula
  desc "Security scanner for AI-built apps: finds, proves and fixes the holes"
  homepage "https://getlockpick.com"
  version "0.2.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.2.0/lockpick-aarch64-apple-darwin.tar.gz"
      sha256 "f05821b3a701918f2f3ccef8491a2c2cde4956de0e29d78ddeb5f2b51b984a25"
    end
    on_intel do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.2.0/lockpick-x86_64-apple-darwin.tar.gz"
      sha256 "b02752544ed1ee08e645489e43effd8a3192491a69a46b89093f47ca4bb1d02a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.2.0/lockpick-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6aa9a02bd60220b16464409bfe584ab9c3600822da15e88efead15bb8350c950"
    end
    on_intel do
      url "https://github.com/lockpickhq/lockpick-releases/releases/download/v0.2.0/lockpick-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8f3f048d0cdf8be53663be4d3ca135422d06f06873c70b7d1bc78c659328fd2f"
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
