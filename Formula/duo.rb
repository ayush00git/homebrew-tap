class Duo < Formula
  desc "Claude Code and Codex, side-by-side in one terminal"
  homepage "https://github.com/ayush00git/duo"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ayush00git/duo/releases/download/v0.1.1/duo_darwin_arm64.tar.gz"
      sha256 "cd39eeb9c8b24b3a513ac170fc06645982299d47d1d07c6a6daba0cd2243fc91"
    end
    on_intel do
      url "https://github.com/ayush00git/duo/releases/download/v0.1.1/duo_darwin_amd64.tar.gz"
      sha256 "9c29a2be69150111d2e3547d0b81633865474baa1663253f9cbe4ee0c30707f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ayush00git/duo/releases/download/v0.1.1/duo_linux_arm64.tar.gz"
      sha256 "0bddf1d40fb7e07f0a7b0b3f1755810d0e3caa3a96121b7256ada9438713ea25"
    end
    on_intel do
      url "https://github.com/ayush00git/duo/releases/download/v0.1.1/duo_linux_amd64.tar.gz"
      sha256 "bea3d71ac067b695d39e5c092ae1f69647af30314a3320b45cea45c627ed7748"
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
