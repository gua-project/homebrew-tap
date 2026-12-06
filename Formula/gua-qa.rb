class GuaQa < Formula
  desc "Run game UI and visual tests locally or with Gua Cloud"
  homepage "https://github.com/gua-project/gua-qa"
  version "0.1.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gua-project/gua-qa/releases/download/gua-qa-v0.1.3/gua-qa-osx-arm64.tar.gz"
      sha256 "08c0c4008419f4157ffcee88b2b6464bd5c9e5fc7b05c33650add9ff315b1f14"
    else
      url "https://github.com/gua-project/gua-qa/releases/download/gua-qa-v0.1.3/gua-qa-osx-x64.tar.gz"
      sha256 "d7c92742e6c4c8726176add8059e1bccd9b62cf48a6e4e4b56c7fdf8540080c9"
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
