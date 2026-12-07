class GuaQa < Formula
  desc "Run game UI and visual tests locally or with Gua Cloud"
  homepage "https://github.com/gua-project/gua-qa"
  version "0.1.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gua-project/gua-qa/releases/download/gua-qa-v0.1.4/gua-qa-osx-arm64.tar.gz"
      sha256 "6eea9c821463d53b5f87bc6342307620e89990d908b568d6ced580c7508021be"
    else
      url "https://github.com/gua-project/gua-qa/releases/download/gua-qa-v0.1.4/gua-qa-osx-x64.tar.gz"
      sha256 "d40d6cc0a72a2ec049d6150c070f39dd7b96bd6c3e4993dfb1c94aa525a8b867"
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
