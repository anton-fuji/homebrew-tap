class Ghatop < Formula
  desc "Monitor GitHub Actions and inspect CI failures in the terminal"
  homepage "https://github.com/anton-fuji/ghatop"
  version "0.1.0"
  license "MIT"

  head do
    url "https://github.com/anton-fuji/ghatop.git", branch: "main"
    depends_on "go" => :build
  end

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/anton-fuji/ghatop/releases/download/v0.1.0/ghatop_v0.1.0_darwin_arm64.tar.gz"
      sha256 "dc912a139aa0fb1e832c28ed33640c9a2e818ca136f01b98336cbcae7d53695c"
    end

    on_intel do
      url "https://github.com/anton-fuji/ghatop/releases/download/v0.1.0/ghatop_v0.1.0_darwin_amd64.tar.gz"
      sha256 "ea1c6f861f7b40cd1bf741770c876b9b5a694268ba9055cd7d22051a37853928"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anton-fuji/ghatop/releases/download/v0.1.0/ghatop_v0.1.0_linux_arm64.tar.gz"
      sha256 "18698260b524d34ceea0db4fe1046b690d5d2486a2e61cf9cd3c4aad7d0b4b9e"
    end

    on_intel do
      url "https://github.com/anton-fuji/ghatop/releases/download/v0.1.0/ghatop_v0.1.0_linux_amd64.tar.gz"
      sha256 "be86e0fcb53f265e1a2e1e2298959e3e68bde02715e5c0efeb2c204284bf3454"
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
