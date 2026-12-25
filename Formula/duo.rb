class Duo < Formula
  desc "Claude Code and Codex, side-by-side in one terminal"
  homepage "https://github.com/ayush00git/duo"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ayush00git/duo/releases/download/v0.1.0/duo_darwin_arm64.tar.gz"
      sha256 "beac69899c5c7d4fb44ca40988bddc2d19df117bdc3161e7a6387d13c74d8d02"
    end
    on_intel do
      url "https://github.com/ayush00git/duo/releases/download/v0.1.0/duo_darwin_amd64.tar.gz"
      sha256 "e2d84336047ceb9c935d45bda8c1545af3e1c17980eb34130edd737b024dbbd0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ayush00git/duo/releases/download/v0.1.0/duo_linux_arm64.tar.gz"
      sha256 "6ff79b9a2b450fcc70fd349efc720dfaa5d8ff4200ef45b27ec11b75359bb1d7"
    end
    on_intel do
      url "https://github.com/ayush00git/duo/releases/download/v0.1.0/duo_linux_amd64.tar.gz"
      sha256 "ca2489d4712635b910387fac6ef42873fa807ae8550254c66d196401075afa3b"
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
