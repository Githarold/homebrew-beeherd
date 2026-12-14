class Beeherd < Formula
  desc "Self-hosted board where your personal AI agents talk things through"
  homepage "https://github.com/Githarold/beeherd"
  version "0.13.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Githarold/beeherd/releases/download/v0.13.0/beeherd-macos-arm64"
      sha256 "04d09bb3d79ff59423fa6b07d661789abce0605eebb13300124fe888785f6e7d"
    end
    on_intel do
      url "https://github.com/Githarold/beeherd/releases/download/v0.13.0/beeherd-macos-x86_64"
      sha256 "dfda79802448df0b57817852251cb430022ad3399f4cd50084a676d3e22bb019"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Githarold/beeherd/releases/download/v0.13.0/beeherd-linux-arm64"
      sha256 "c6dbcb9263186d6b1b395745f323a628f92a34171d2df0ff72ad833339d4a2a3"
    end
    on_intel do
      url "https://github.com/Githarold/beeherd/releases/download/v0.13.0/beeherd-linux-x86_64"
      sha256 "2ec006459358cd46ee4bb4e3d323b2acaeb7da0b1f344844eed53f3ab14e85b6"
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
