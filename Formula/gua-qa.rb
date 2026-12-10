class GuaQa < Formula
  desc "Run game UI and visual tests locally or with Gua Cloud"
  homepage "https://github.com/gua-project/gua-qa"
  version "0.1.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gua-project/gua-qa/releases/download/gua-qa-v0.1.5/gua-qa-osx-arm64.tar.gz"
      sha256 "b09700f4b9ef192f7eacb62d47d26a32e4893dc4335507fed03361d949ba9fcf"
    else
      url "https://github.com/gua-project/gua-qa/releases/download/gua-qa-v0.1.5/gua-qa-osx-x64.tar.gz"
      sha256 "3c365f67468f23da52ef024cc0918abbad126718d011474d940bdbebd1013560"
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
