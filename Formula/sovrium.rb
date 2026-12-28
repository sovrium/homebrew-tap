# Homebrew formula for Sovrium
# Auto-updated by scripts/build/update-homebrew-formula.ts
#
# Install: brew install sovrium/tap/sovrium
# Upgrade: brew upgrade sovrium/tap/sovrium

class Sovrium < Formula
  desc "Configuration-driven web application platform"
  homepage "https://sovrium.com"
  version "0.52.0"
  license "BUSL-1.1"

  on_macos do
    on_intel do
      url "https://github.com/sovrium/sovrium/releases/download/v0.52.0/sovrium-0.52.0-darwin-x64.tar.gz"
      sha256 "828313f1b17642f4755896de0fbac8cf88c2a413f2815adbcd73a082227aa75c"
    end
    on_arm do
      url "https://github.com/sovrium/sovrium/releases/download/v0.52.0/sovrium-0.52.0-darwin-arm64.tar.gz"
      sha256 "1ec9cbff4d33aa0bb6b1d94f2d1739ba24f95f6b8e6f8b7697df4884577fe4fd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sovrium/sovrium/releases/download/v0.52.0/sovrium-0.52.0-linux-x64.tar.gz"
      sha256 "81e36073b6624778afc883971c72369636f3ca6846a05aebbc46759598997534"
    end
    on_arm do
      url "https://github.com/sovrium/sovrium/releases/download/v0.52.0/sovrium-0.52.0-linux-arm64.tar.gz"
      sha256 "db0ac59e2171a78fe738ab343ec3f7e922c4c9ec2e118b7edd924bbb28c34875"
    end
  end

  def install
    bin.install "sovrium"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sovrium --version").strip
  end
end
