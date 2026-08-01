class Dibo < Formula
  desc "A CLI tool for generating .dockerignore files from templates"
  homepage "https://github.com/anton-fuji/dibo"
  url "https://github.com/anton-fuji/dibo/archive/refs/tags/v0.4.1.tar.gz"
  sha256 "20bbc30db54d8e9aaca6ef61effd5f912c54c26d12d58970f8fa117592771fe8"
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
