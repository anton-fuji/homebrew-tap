class Ghatop < Formula
  desc "Monitor GitHub Actions and inspect CI failures in the terminal"
  homepage "https://github.com/anton-fuji/ghatop"
  version "0.1.4"
  license "MIT"

  head do
    url "https://github.com/anton-fuji/ghatop.git", branch: "main"
    depends_on "go" => :build
  end

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/anton-fuji/ghatop/releases/download/v0.1.4/ghatop_v0.1.4_darwin_arm64.tar.gz"
      sha256 "94585faecbcec5ea0cf44fd1348790853c86c56e82bf6ea0f40fdd8a18d5e543"
    end

    on_intel do
      url "https://github.com/anton-fuji/ghatop/releases/download/v0.1.4/ghatop_v0.1.4_darwin_amd64.tar.gz"
      sha256 "500f1dabe9083e7223a8ccd8f905231e24a24f7579e44c780d83184abf1deafd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anton-fuji/ghatop/releases/download/v0.1.4/ghatop_v0.1.4_linux_arm64.tar.gz"
      sha256 "5422bc75733df0edd85b9bdf8acab5aaa0d4bfa2ea99b0e52708545226ba260a"
    end

    on_intel do
      url "https://github.com/anton-fuji/ghatop/releases/download/v0.1.4/ghatop_v0.1.4_linux_amd64.tar.gz"
      sha256 "30aee95d92a24c535cbe4a762e38a515f119b6b0a9cf796bbb5f3cbeaff24cfd"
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
