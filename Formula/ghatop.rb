class Ghatop < Formula
  desc "Monitor GitHub Actions and inspect CI failures in the terminal"
  homepage "https://github.com/anton-fuji/ghatop"
  license "MIT"
  head "https://github.com/anton-fuji/ghatop.git", branch: "main"

  depends_on "go" => :build
  depends_on "gh"

  def install
    system "go", "build", *std_go_args, "./cmd/ghatop"
  end

  test do
    assert_match "ghatop ", shell_output("#{bin}/ghatop --version")
    assert_match "ghatop demo", shell_output("#{bin}/ghatop --help")
  end
end
