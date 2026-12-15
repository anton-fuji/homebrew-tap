class Ghatop < Formula
  desc "Monitor GitHub Actions and inspect CI failures in the terminal"
  homepage "https://github.com/anton-fuji/ghatop"
  version "0.1.1"
  license "MIT"

  head do
    url "https://github.com/anton-fuji/ghatop.git", branch: "main"
    depends_on "go" => :build
  end

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/anton-fuji/ghatop/releases/download/v0.1.1/ghatop_v0.1.1_darwin_arm64.tar.gz"
      sha256 "61cf4e8a78d0bd5f75c41043ece90ac3aab44993e963fdac459901d3d5407785"
    end

    on_intel do
      url "https://github.com/anton-fuji/ghatop/releases/download/v0.1.1/ghatop_v0.1.1_darwin_amd64.tar.gz"
      sha256 "9b4c7336abae9d10b1cada4d6f358b5c8041310bb3fc23c3ddbedc762c7c252a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anton-fuji/ghatop/releases/download/v0.1.1/ghatop_v0.1.1_linux_arm64.tar.gz"
      sha256 "7b181150ca0eabf6702719feba9078d573fa936e4cd5d124bb1d3dae4e8090a2"
    end

    on_intel do
      url "https://github.com/anton-fuji/ghatop/releases/download/v0.1.1/ghatop_v0.1.1_linux_amd64.tar.gz"
      sha256 "857391fef665e695cd80be8c77e1b8bbf61f9037d802606f1b1a3a0f38329e28"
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
