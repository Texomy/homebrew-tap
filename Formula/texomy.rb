class Texomy < Formula
  desc "Extract typed JSON from text with Texomy specs"
  homepage "https://texomy.com"
  version "1.0.0-rc.13"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/Texomy/texomy-releases/releases/download/v1.0.0-rc.13/texomy-macos-arm64.tar.gz"
      sha256 "eb34e1ca597515f191daec5f5e4bff9d9d115bc478e7e2ec2ccf499261ffef93"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Texomy/texomy-releases/releases/download/v1.0.0-rc.13/texomy-linux-x64.tar.gz"
      sha256 "afee6019f9d1bec4dd2948a3e223116ff80d828a31f2ec7d4f2f10a8634429de"
    end

    on_arm do
      url "https://github.com/Texomy/texomy-releases/releases/download/v1.0.0-rc.13/texomy-linux-arm64.tar.gz"
      sha256 "368e55e74ad5b34d6611cfa1f8cce86aa16612ac15abdb1424b16c0811b82785"
    end
  end

  def install
    bin.install "texomy"
    prefix.install "LICENSE.txt", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "texomy #{version}", shell_output("#{bin}/texomy --version")
  end
end
