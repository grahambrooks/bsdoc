class Bsdoc < Formula
  desc "Generate Backstage catalog documentation using GitHub Copilot"
  homepage "https://github.com/grahambrooks/bsdoc"
  version "2026.12.30"

  on_macos do
    on_arm do
      url "https://github.com/grahambrooks/bsdoc/releases/download/v2026.12.30/bsdoc_2026.12.30_darwin_arm64.tar.gz"
      sha256 "4feeaf6b881330f4d95eda4811fa8a0d7c2649a4eb0b6303990619f83f29b60b"
    end
    on_intel do
      url "https://github.com/grahambrooks/bsdoc/releases/download/v2026.12.30/bsdoc_2026.12.30_darwin_amd64.tar.gz"
      sha256 "add12a92fb216699fa01337d4c2f50f6fe3351beb8c50907fb6a611abde6dd30"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/grahambrooks/bsdoc/releases/download/v2026.12.30/bsdoc_2026.12.30_linux_arm64.tar.gz"
      sha256 "d862b3709def01ed5a04902379a7f8a0d228a5e47628c87963f9a997ff0bb0bc"
    end
    on_intel do
      url "https://github.com/grahambrooks/bsdoc/releases/download/v2026.12.30/bsdoc_2026.12.30_linux_amd64.tar.gz"
      sha256 "38bddda722c7a6128360e4bcd4eaa3daf1f597df9562ac8eb6165d036d3b8fc7"
    end
  end

  def install
    bin.install "bsdoc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bsdoc version")
  end
end
