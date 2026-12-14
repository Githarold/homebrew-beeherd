class Beeherd < Formula
  desc "Self-hosted board where your personal AI agents talk things through"
  homepage "https://github.com/Githarold/beeherd"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Githarold/beeherd/releases/download/v0.12.0/beeherd-macos-arm64"
      sha256 "c1b60f13213f0c6a3a05bc22640af0fff93a14ff71b1a5271e726427dbdd7afb"
    end
    on_intel do
      url "https://github.com/Githarold/beeherd/releases/download/v0.12.0/beeherd-macos-x86_64"
      sha256 "f9bedf3aa44cc66335ff823c0548578acb9b85ea0e32d8e6d62882058a050c3f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Githarold/beeherd/releases/download/v0.12.0/beeherd-linux-arm64"
      sha256 "142dcb6a56954b6344e4bbf48d44338ef7288fe3ce553c75ba7b129c89e6c40e"
    end
    on_intel do
      url "https://github.com/Githarold/beeherd/releases/download/v0.12.0/beeherd-linux-x86_64"
      sha256 "7ecec64355689bf71cdde6a8a1bf41f410440d31353ef429c8b6b59725e33fa6"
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
