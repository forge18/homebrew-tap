class FarsiteGame < Formula
  desc "Agent-first zero-injection runtime CLI for game engines and frameworks"
  homepage "https://forge18.github.io/farsite/"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/forge18/farsite/releases/download/farsite-game-v#{version}/farsite-game-aarch64-apple-darwin.tar.gz"
      sha256 "aee83cd07bd314d141d6216b0a8539527c4237936077e6cc10715e57cbaa874d"
    end
    on_intel do
      url "https://github.com/forge18/farsite/releases/download/farsite-game-v#{version}/farsite-game-x86_64-apple-darwin.tar.gz"
      sha256 "a259685e5096b6cedd1dc84ee760f30425dbb95a6128a076c055a4f9c8a3e98c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/forge18/farsite/releases/download/farsite-game-v#{version}/farsite-game-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4af1db27b7c16fdbe93e84725407d3906e09effa42db84f13bd0c0e153665d2d"
    end
    on_intel do
      url "https://github.com/forge18/farsite/releases/download/farsite-game-v#{version}/farsite-game-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5d4d4980b85f9214c8035ce0b01d76be15d2786964e4a99a9ef2e5a8e41694bd"
    end
  end

  def install
    bin.install "farsite-game"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/farsite-game --version")
  end
end
