class Dibo < Formula
  desc "A CLI tool for generating .dockerignore files from templates"
  homepage "https://github.com/anton-fuji/dibo"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/anton-fuji/dibo/releases/download/v0.4.2/dibo_0.4.2_Darwin_arm64.tar.gz"
      sha256 "b5d325b600785ade177d24815c6a97871bea6507632e3872267e16cfc4272685"
    end
    on_intel do
      url "https://github.com/anton-fuji/dibo/releases/download/v0.4.2/dibo_0.4.2_Darwin_x86_64.tar.gz"
      sha256 "52920b65cf507393f94d9e2724fd3ae75d479fef0d866d11379cedaed3238b57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anton-fuji/dibo/releases/download/v0.4.2/dibo_0.4.2_Linux_arm64.tar.gz"
      sha256 "668cc8479ba11652d6a30ee338340a3583b6fc165d16b7afa68c30ccea7abeac"
    end
    on_intel do
      url "https://github.com/anton-fuji/dibo/releases/download/v0.4.2/dibo_0.4.2_Linux_x86_64.tar.gz"
      sha256 "90f61bd4a942209c5f80d2b59bfa632b118198ae83df16e07a1fd82153543a5a"
    end
  end

  def install
    bin.install "dibo"
    generate_completions_from_executable(bin/"dibo", shell_parameter_format: :cobra, shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dibo --version")
  end
end
