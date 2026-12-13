class GuaQa < Formula
  desc "Run game UI and visual tests locally or with Gua Cloud"
  homepage "https://github.com/gua-project/gua-qa"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gua-project/gua-qa/releases/download/gua-qa-v1.0.0/gua-qa-osx-arm64.tar.gz"
      sha256 "01e3d814578064df2756192a4ac6d4f9c865d707934dc40115cf0d1f3e045c35"
    else
      url "https://github.com/gua-project/gua-qa/releases/download/gua-qa-v1.0.0/gua-qa-osx-x64.tar.gz"
      sha256 "871be47947a2a5d39d57041b372de7f0a6edb9d6a118f0e6014b6ac5a3228be0"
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
