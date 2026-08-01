class Dibo < Formula
  desc "A CLI tool for generating .dockerignore files from templates"
  homepage "https://github.com/anton-fuji/dibo"
  url "https://github.com/anton-fuji/dibo/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "a873caea5cc1127bd8f6911f0f51cfcc80b60440ab0df61bf97259ae34b44dc3"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X github.com/anton-fuji/dibo/cmd.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags), "."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dibo --version")
  end
end
