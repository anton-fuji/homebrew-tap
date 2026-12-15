class Ghatop < Formula
  desc "Monitor GitHub Actions and inspect CI failures in the terminal"
  homepage "https://github.com/anton-fuji/ghatop"
  version "0.1.2"
  license "MIT"

  head do
    url "https://github.com/anton-fuji/ghatop.git", branch: "main"
    depends_on "go" => :build
  end

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/anton-fuji/ghatop/releases/download/v0.1.2/ghatop_v0.1.2_darwin_arm64.tar.gz"
      sha256 "18ea83db9ec470ca0c93a73998fa23bcf80f321b970c17d304442c2724ec3e60"
    end

    on_intel do
      url "https://github.com/anton-fuji/ghatop/releases/download/v0.1.2/ghatop_v0.1.2_darwin_amd64.tar.gz"
      sha256 "d4377a882e3a76c9ca528f73f1be2bc9b65744395c00d6269ee9e57b20edf3d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anton-fuji/ghatop/releases/download/v0.1.2/ghatop_v0.1.2_linux_arm64.tar.gz"
      sha256 "05da7453e523ed441b179bf550d12a7106f22ecfde93fa6d2cfe3619df448098"
    end

    on_intel do
      url "https://github.com/anton-fuji/ghatop/releases/download/v0.1.2/ghatop_v0.1.2_linux_amd64.tar.gz"
      sha256 "5e2b5db93c2aa4bf4d286be60452f5271cd67d9913cdbfd84ec091252aa08f51"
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
