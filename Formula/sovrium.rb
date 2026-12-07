# Homebrew formula for Sovrium
# Auto-updated by scripts/build/update-homebrew-formula.ts
#
# Install: brew install sovrium/tap/sovrium
# Upgrade: brew upgrade sovrium/tap/sovrium

class Sovrium < Formula
  desc "Configuration-driven web application platform"
  homepage "https://sovrium.com"
  version "0.49.0"
  license "BUSL-1.1"

  on_macos do
    on_intel do
      url "https://github.com/sovrium/sovrium/releases/download/v0.49.0/sovrium-0.49.0-darwin-x64.tar.gz"
      sha256 "8a51a696ae3867b26de38b92bfe4f26efe1208824610eabea5fe8f181eebb04b"
    end
    on_arm do
      url "https://github.com/sovrium/sovrium/releases/download/v0.49.0/sovrium-0.49.0-darwin-arm64.tar.gz"
      sha256 "5cf583a755c637e14cdd9c20b6cd76a996479e5a04aeaaa3c4a2d3531e842dd1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sovrium/sovrium/releases/download/v0.49.0/sovrium-0.49.0-linux-x64.tar.gz"
      sha256 "ed7e2bdbba16a10597f0c4f68c5c5df9945c80840d08b51e5b56a0adc2de3253"
    end
    on_arm do
      url "https://github.com/sovrium/sovrium/releases/download/v0.49.0/sovrium-0.49.0-linux-arm64.tar.gz"
      sha256 "6e8bc5589ff53e004feb8f3c509e3ddffd5c853b29aa0e6f3790feff7a52199e"
    end
  end

  def install
    bin.install "sovrium"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sovrium --version").strip
  end
end
