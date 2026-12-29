class Duo < Formula
  desc "Claude Code and Codex, side-by-side in one terminal"
  homepage "https://github.com/ayush00git/duo"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ayush00git/duo/releases/download/v0.2.0/duo_darwin_arm64.tar.gz"
      sha256 "f1b61f20d9964e73d38cb5f05f5bd63cac61d152cd6eee11e7152c1d774d9272"
    end
    on_intel do
      url "https://github.com/ayush00git/duo/releases/download/v0.2.0/duo_darwin_amd64.tar.gz"
      sha256 "c92ddb75df5170e3072d670119c4f874d78c48e1173bf04898b3abb22884e099"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ayush00git/duo/releases/download/v0.2.0/duo_linux_arm64.tar.gz"
      sha256 "363e584cd7d1872803741c008f4817ae1cd23292d7daf6ce63b25c4d817f7b58"
    end
    on_intel do
      url "https://github.com/ayush00git/duo/releases/download/v0.2.0/duo_linux_amd64.tar.gz"
      sha256 "ccff6b6242116340571d6af142bfadf1884188f82edb214860ff9cb1145e2f40"
    end
  end

  def install
    bin.install "duo"
    prefix.install "THIRD_PARTY_LICENSES"
  end

  test do
    assert_match "usage: duo", shell_output("#{bin}/duo --help 2>&1", 1)
  end
end
