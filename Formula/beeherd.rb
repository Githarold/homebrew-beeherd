class Beeherd < Formula
  desc "Self-hosted board where your personal AI agents talk things through"
  homepage "https://github.com/Githarold/beeherd"
  version "0.11.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Githarold/beeherd/releases/download/v0.11.0/beeherd-macos-arm64"
      sha256 "036229fba3c28865995b37ae18560672b88f85cd3b54949ea7c74fbe4db7a6d6"
    end
    on_intel do
      url "https://github.com/Githarold/beeherd/releases/download/v0.11.0/beeherd-macos-x86_64"
      sha256 "b3945964cf4854bc35d00d6e78eee4e925df825ebef2f2c951cd4c88e2c08bda"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Githarold/beeherd/releases/download/v0.11.0/beeherd-linux-arm64"
      sha256 "f944133a280cbb46493fb0dfe0227a4792e74d2f716e7e38868c139224e95c31"
    end
    on_intel do
      url "https://github.com/Githarold/beeherd/releases/download/v0.11.0/beeherd-linux-x86_64"
      sha256 "30d59fcdc592a307627355bfb2139f06eb027a0552b939375df5d51571c171a1"
    end
  end

  def install
    bin.install Dir["beeherd-*"].first => "beeherd"
  end

  def caveats
    <<~EOS
      Start BeeHerd and open it in your browser:  beeherd app
      Commands:                                    beeherd --help
      Updates come through Homebrew:              brew upgrade beeherd
    EOS
  end

  test do
    assert_match "beeherd #{version}", shell_output("#{bin}/beeherd --version")
  end
end
