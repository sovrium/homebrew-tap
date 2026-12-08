# Homebrew formula for Sovrium
# Auto-updated by scripts/build/update-homebrew-formula.ts
#
# Install: brew install sovrium/tap/sovrium
# Upgrade: brew upgrade sovrium/tap/sovrium

class Sovrium < Formula
  desc "Configuration-driven web application platform"
  homepage "https://sovrium.com"
  version "0.50.0"
  license "BUSL-1.1"

  on_macos do
    on_intel do
      url "https://github.com/sovrium/sovrium/releases/download/v0.50.0/sovrium-0.50.0-darwin-x64.tar.gz"
      sha256 "53d243f3840aff51852711924619437ca77a91eb2d9cc293c8eb5d5b17159184"
    end
    on_arm do
      url "https://github.com/sovrium/sovrium/releases/download/v0.50.0/sovrium-0.50.0-darwin-arm64.tar.gz"
      sha256 "016ff62652aaf3ab201878580845b4e386e95a6157864afbac7a1e741c1065e5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sovrium/sovrium/releases/download/v0.50.0/sovrium-0.50.0-linux-x64.tar.gz"
      sha256 "8d9b91325c8639742adb4b7e62f4022c4645cb08ec6c85f61be0c89b08a69b12"
    end
    on_arm do
      url "https://github.com/sovrium/sovrium/releases/download/v0.50.0/sovrium-0.50.0-linux-arm64.tar.gz"
      sha256 "4384c4a6f874902d48e4a77e4c4188883b601b1ac73336ba848674c1ea9fc792"
    end
  end

  def install
    bin.install "sovrium"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sovrium --version").strip
  end
end
