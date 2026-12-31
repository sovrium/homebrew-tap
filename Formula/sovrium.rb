# Homebrew formula for Sovrium
# Auto-updated by scripts/build/update-homebrew-formula.ts
#
# Install: brew install sovrium/tap/sovrium
# Upgrade: brew upgrade sovrium/tap/sovrium

class Sovrium < Formula
  desc "Configuration-driven web application platform"
  homepage "https://sovrium.com"
  version "0.53.1"
  license "BUSL-1.1"

  on_macos do
    on_intel do
      url "https://github.com/sovrium/sovrium/releases/download/v0.53.1/sovrium-0.53.1-darwin-x64.tar.gz"
      sha256 "b9e9c83fcd406cb191a166c78c5de174d5daa778092bd2b3576dca04e481fd9c"
    end
    on_arm do
      url "https://github.com/sovrium/sovrium/releases/download/v0.53.1/sovrium-0.53.1-darwin-arm64.tar.gz"
      sha256 "e8e020a04d88a08bc7fba3f2b8e0fae03421ca921c8917aa8fa85472edf4fe63"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sovrium/sovrium/releases/download/v0.53.1/sovrium-0.53.1-linux-x64.tar.gz"
      sha256 "f75af854b7bd62a61d9e959c032aac2b38075eee01b2f4fa8e4ade73fd8b2828"
    end
    on_arm do
      url "https://github.com/sovrium/sovrium/releases/download/v0.53.1/sovrium-0.53.1-linux-arm64.tar.gz"
      sha256 "cea93a7cc55f4e4c475627312b1ddf6a439e7a9123c0fb06d541c50b71a21db8"
    end
  end

  def install
    bin.install "sovrium"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sovrium --version").strip
  end
end
