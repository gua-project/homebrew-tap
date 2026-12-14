class GuaQa < Formula
  desc "Run game UI and visual tests locally or with Gua Cloud"
  homepage "https://github.com/gua-project/gua-qa"
  version "1.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gua-project/gua-qa/releases/download/gua-qa-v1.0.1/gua-qa-osx-arm64.tar.gz"
      sha256 "1168688b9109308501ac0d6319e298f0e50de70dd31e2415aea70b4d4252b8c2"
    else
      url "https://github.com/gua-project/gua-qa/releases/download/gua-qa-v1.0.1/gua-qa-osx-x64.tar.gz"
      sha256 "967dbb1a489cf2c6723885545f45ec76840c59f1709e85d41ab5d898f3531623"
    end
  end

  depends_on :macos

  def install
    bin.install "gua-qa"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gua-qa --version")
  end
end
