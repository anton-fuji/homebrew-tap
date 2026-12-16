class Ghatop < Formula
  desc "Monitor GitHub Actions and inspect CI failures in the terminal"
  homepage "https://github.com/anton-fuji/ghatop"
  version "0.1.3"
  license "MIT"

  head do
    url "https://github.com/anton-fuji/ghatop.git", branch: "main"
    depends_on "go" => :build
  end

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/anton-fuji/ghatop/releases/download/v0.1.3/ghatop_v0.1.3_darwin_arm64.tar.gz"
      sha256 "a10167ae539b78da42c2ecba98c434111ad721c77c5dd13e058163ba611a5422"
    end

    on_intel do
      url "https://github.com/anton-fuji/ghatop/releases/download/v0.1.3/ghatop_v0.1.3_darwin_amd64.tar.gz"
      sha256 "89b91784aad9d835e02d384d75cc721858fe120b995963940a3186dc6f3aaae0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anton-fuji/ghatop/releases/download/v0.1.3/ghatop_v0.1.3_linux_arm64.tar.gz"
      sha256 "f22da780c9cb5ce6b6028d7076f856fe58ca3489324a71284920f2a2fa301912"
    end

    on_intel do
      url "https://github.com/anton-fuji/ghatop/releases/download/v0.1.3/ghatop_v0.1.3_linux_amd64.tar.gz"
      sha256 "abf241901dec95fe1d8f3a701bf5b8f7c78b63c3e5758ed45cac2053021eed39"
    end
  end

  def install
    if build.head?
      system "go", "build", *std_go_args, "./cmd/ghatop"
    else
      bin.install "ghatop"
    end
  end

  test do
    assert_match "ghatop ", shell_output("#{bin}/ghatop --version")
  end
end
