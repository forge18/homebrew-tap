class FarsiteWeb < Formula
  desc "Token-efficient browser automation CLI for AI agents"
  homepage "https://forge18.github.io/farsite/"
  version "0.9.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/forge18/farsite/releases/download/farsite-web-v#{version}/farsite-web-aarch64-apple-darwin.tar.gz"
      sha256 "4a758641e36841b8cd621a8f1c76615c768d463793da7003dc272592f287b16f"
    end
    on_intel do
      url "https://github.com/forge18/farsite/releases/download/farsite-web-v#{version}/farsite-web-x86_64-apple-darwin.tar.gz"
      sha256 "babd434a1de6fb6008418c2021d68e8209685907b2eeff9d16b220aa3ad2be0a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/forge18/farsite/releases/download/farsite-web-v#{version}/farsite-web-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cdfa69dfa0f30ea99ad9ecb00041d3c12ccbc39ad64ffdde4fedde04457a3448"
    end
    on_intel do
      url "https://github.com/forge18/farsite/releases/download/farsite-web-v#{version}/farsite-web-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "62e4bcaf2a84c27ac6b881c82618a2440e19b4670825ed5f15878841630c6567"
    end
  end

  def install
    bin.install "farsite-web"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/farsite-web --version")
  end
end
