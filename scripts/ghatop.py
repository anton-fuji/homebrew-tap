"""Generate the ghatop stable formula from an explicitly selected release."""

import hashlib
from pathlib import Path
import re
import sys

tag, directory = sys.argv[1:]
if not re.fullmatch(r"v(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)", tag):
    raise SystemExit("Expected vMAJOR.MINOR.PATCH")
version = tag[1:]
formula = Path("Formula/ghatop.rb")
old = re.search(r'^  version "([0-9.]+)"$', formula.read_text(), re.M)
if old and tuple(map(int, version.split("."))) <= tuple(map(int, old[1].split("."))):
    raise SystemExit(f"Choose a version newer than {old[1]}")

dist = Path(directory)
manifest = (dist / "checksums.txt").read_text().splitlines()
blocks = []
for os, platform in (("darwin", "macos"), ("linux", "linux")):
    entries = []
    for arch, cpu in (("arm64", "arm"), ("amd64", "intel")):
        name = f"ghatop_{tag}_{os}_{arch}.tar.gz"
        digest = hashlib.sha256((dist / name).read_bytes()).hexdigest()
        if manifest.count(f"{digest}  {name}") != 1:
            raise SystemExit(f"Missing or incorrect checksum for {name}")
        entries.append(f'''    on_{cpu} do
      url "https://github.com/anton-fuji/ghatop/releases/download/{tag}/{name}"
      sha256 "{digest}"
    end''')
    blocks.append(f"  on_{platform} do\n" + "\n\n".join(entries) + "\n  end")

platforms = "\n\n".join(blocks)
formula.write_text(f'''class Ghatop < Formula
  desc "Monitor GitHub Actions and inspect CI failures in the terminal"
  homepage "https://github.com/anton-fuji/ghatop"
  version "{version}"
  license "MIT"

  head do
    url "https://github.com/anton-fuji/ghatop.git", branch: "main"
    depends_on "go" => :build
  end

  depends_on "gh"

{platforms}

  def install
    if build.head?
      system "go", "build", *std_go_args, "./cmd/ghatop"
    else
      bin.install "ghatop"
    end
  end

  test do
    assert_match "ghatop ", shell_output("#{{bin}}/ghatop --version")
  end
end
''')
