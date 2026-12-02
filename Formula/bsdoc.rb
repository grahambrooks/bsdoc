class Bsdoc < Formula
  desc "Generate Backstage catalog documentation using GitHub Copilot"
  homepage "https://github.com/grahambrooks/bsdoc"
  version "2026.12.2"

  on_macos do
    on_arm do
      url "https://github.com/grahambrooks/bsdoc/releases/download/v2026.12.2/bsdoc_2026.12.2_darwin_arm64.tar.gz"
      sha256 "7492d096c039999b34d6fd79dcc975c0309d42e56b6939ca022432e850263cf5"
    end
    on_intel do
      url "https://github.com/grahambrooks/bsdoc/releases/download/v2026.12.2/bsdoc_2026.12.2_darwin_amd64.tar.gz"
      sha256 "1e11f72690d400af531744bc09d5883a8c7f2054bad6119ea871e410b6269457"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/grahambrooks/bsdoc/releases/download/v2026.12.2/bsdoc_2026.12.2_linux_arm64.tar.gz"
      sha256 "c6c26ee03f4c283e935ef3a0af5a3c43af6d80b7897121b8591dcd260b0c9d9b"
    end
    on_intel do
      url "https://github.com/grahambrooks/bsdoc/releases/download/v2026.12.2/bsdoc_2026.12.2_linux_amd64.tar.gz"
      sha256 "e7c394adac514df35ec19af2e36fe9730bc486e3f9709136f2b4a441eedb480b"
    end
  end

  def install
    bin.install "bsdoc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bsdoc version")
  end
end
