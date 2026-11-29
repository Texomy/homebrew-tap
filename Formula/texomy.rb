class Texomy < Formula
  desc "Extract typed JSON from text with Texomy specs"
  homepage "https://texomy.com"
  version "1.0.0-rc.12"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/Texomy/texomy-releases/releases/download/v1.0.0-rc.12/texomy-macos-arm64.tar.gz"
      sha256 "1e192f72685906b5fc84a666168c8707bc9f7a4c496c4f4f758cfbf10accd801"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Texomy/texomy-releases/releases/download/v1.0.0-rc.12/texomy-linux-x64.tar.gz"
      sha256 "ec6836ee9e4940b2f2766f72543277422504a2c468eee300a12635a9ae6241f6"
    end

    on_arm do
      url "https://github.com/Texomy/texomy-releases/releases/download/v1.0.0-rc.12/texomy-linux-arm64.tar.gz"
      sha256 "f7f72daa8f9a164e21f324484d55cfd64636a8a5374f0f94357290e0679dda37"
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
