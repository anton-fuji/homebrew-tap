class Dibo < Formula
  desc "A CLI tool for generating .dockerignore files from templates"
  homepage "https://github.com/anton-fuji/dibo"
  url "https://github.com/anton-fuji/dibo/archive/refs/tags/v0.4.2.tar.gz"
  sha256 "0226595c7a0e743e89bd655be7a06816ada0e11d86c86d60424ca0663f25b375"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X github.com/anton-fuji/dibo/cmd.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags), "."
    generate_completions_from_executable(bin/"dibo", shell_parameter_format: :cobra, shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dibo --version")
  end
end
