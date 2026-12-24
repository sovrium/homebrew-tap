# Homebrew formula for Sovrium
# Auto-updated by scripts/build/update-homebrew-formula.ts
#
# Install: brew install sovrium/tap/sovrium
# Upgrade: brew upgrade sovrium/tap/sovrium

class Sovrium < Formula
  desc "Configuration-driven web application platform"
  homepage "https://sovrium.com"
  version "0.51.0"
  license "BUSL-1.1"

  on_macos do
    on_intel do
      url "https://github.com/sovrium/sovrium/releases/download/v0.51.0/sovrium-0.51.0-darwin-x64.tar.gz"
      sha256 "d97b18c73584cbed4b7b38e014ba6b9c51dc991367506c22ec9321bc67adfb3d"
    end
    on_arm do
      url "https://github.com/sovrium/sovrium/releases/download/v0.51.0/sovrium-0.51.0-darwin-arm64.tar.gz"
      sha256 "4d31f588371bb13f2c644ed839f5f65d22469666097fefdf4aec5c4c96a220d9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sovrium/sovrium/releases/download/v0.51.0/sovrium-0.51.0-linux-x64.tar.gz"
      sha256 "62bf89a63f34fcd66a884b31203bfafef9a8eb1c9e9bb595e2dbaabc58be6e0d"
    end
    on_arm do
      url "https://github.com/sovrium/sovrium/releases/download/v0.51.0/sovrium-0.51.0-linux-arm64.tar.gz"
      sha256 "402fffe51c43a90222b1072611f52a4c7fb882eaa9fea81d66c10fac606e37dc"
    end
  end

  def install
    bin.install "sovrium"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sovrium --version").strip
  end
end
