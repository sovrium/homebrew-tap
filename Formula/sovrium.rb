# Homebrew formula for Sovrium
# Auto-updated by scripts/build/update-homebrew-formula.ts
#
# Install: brew install sovrium/tap/sovrium
# Upgrade: brew upgrade sovrium/tap/sovrium

class Sovrium < Formula
  desc "Configuration-driven web application platform"
  homepage "https://sovrium.com"
  version "0.48.2"
  license "BUSL-1.1"

  on_macos do
    on_intel do
      url "https://github.com/sovrium/sovrium/releases/download/v0.48.2/sovrium-0.48.2-darwin-x64.tar.gz"
      sha256 "54efb5a1b2dd416c54cd62e4baf6113a4e99e8020a330e3000184c7cbcf8bc4a"
    end
    on_arm do
      url "https://github.com/sovrium/sovrium/releases/download/v0.48.2/sovrium-0.48.2-darwin-arm64.tar.gz"
      sha256 "5117d277e50aa87057558063fc93f35d0fdd34202204eef890d5b1e1cdb89f25"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sovrium/sovrium/releases/download/v0.48.2/sovrium-0.48.2-linux-x64.tar.gz"
      sha256 "ab314d8accf3688db990b5d8ecdae4f6fabc48843557c0588673cee3ec41757e"
    end
    on_arm do
      url "https://github.com/sovrium/sovrium/releases/download/v0.48.2/sovrium-0.48.2-linux-arm64.tar.gz"
      sha256 "dc871c46d77930e22da6ee74631b114b05d9545788b435cbce82f6c6fae0c914"
    end
  end

  def install
    bin.install "sovrium"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sovrium --version").strip
  end
end
