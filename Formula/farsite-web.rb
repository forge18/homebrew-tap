class FarsiteWeb < Formula
  desc "Token-efficient browser automation CLI for AI agents"
  homepage "https://forge18.github.io/farsite/"
  version "0.9.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/forge18/farsite/releases/download/farsite-web-v#{version}/farsite-web-aarch64-apple-darwin.tar.gz"
      sha256 "2e70efed3411b1848aa64b0f0cb18c64cd2170a0f9189f50b7775d1b73f355a7"
    end
    on_intel do
      url "https://github.com/forge18/farsite/releases/download/farsite-web-v#{version}/farsite-web-x86_64-apple-darwin.tar.gz"
      sha256 "e7abcdd9d57bb90eb09a0b1bf93cfb7396f2e0e83f9174e651aaf9fcb9abe854"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/forge18/farsite/releases/download/farsite-web-v#{version}/farsite-web-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f3e42e806e4076974eecaa8184f7c2476872c0c898651d446f959fa07ead6052"
    end
    on_intel do
      url "https://github.com/forge18/farsite/releases/download/farsite-web-v#{version}/farsite-web-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "20ded9b3cedd33c13f1067e0b19b559b508beaa37ccd87b80aada602e2996e10"
    end
  end

  def install
    bin.install "farsite-web"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/farsite-web --version")
  end
end
