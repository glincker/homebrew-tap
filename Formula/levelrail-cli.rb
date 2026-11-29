class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "1.5.15"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.15/levelrail-cli-darwin-arm64"
      sha256 "18473f7b73cbdb84eba065b1613bf7cc020b02790de65c3c053fa02f07cd084a"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.15/levelrail-cli-darwin-amd64"
      sha256 "b32cf8b7dd56e9457a3f05607316efdc82ea41dea3cb63b5302f78b035e4362a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.15/levelrail-cli-linux-arm64"
      sha256 "1337dcfdb3b94d20f58e46b35e584b160ecf290fbe48c0eb9a90318ef8185a95"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.15/levelrail-cli-linux-amd64"
      sha256 "9333f40170e490dd1ff985bd9dab5d6e3d2dd6d746c2642229a2c8c7a559f850"
    end
  end

  def install
    bin.install Dir["levelrail-cli-*"].first => "levelrail-cli"
    chmod 0555, bin/"levelrail-cli"
    generate_completions_from_executable(bin/"levelrail-cli", "completion")
  end

  test do
    assert_match "deploy and run apps on your servers", shell_output("#{bin}/levelrail-cli help")
  end
end
