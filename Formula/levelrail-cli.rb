class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "1.7.4"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.4/levelrail-cli-darwin-arm64"
      sha256 "a171cd12ae2c7d0d9852c44d0105d38d8b92106e3e5ded143bcd8d6fb6894390"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.4/levelrail-cli-darwin-amd64"
      sha256 "5b731bcebb898e3f824c73fb2d923d9be73a7eda7ec6989074ba0d92c837158e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.4/levelrail-cli-linux-arm64"
      sha256 "5505d244ade5eb44ee90c447266156430053ecf9716f0bee3af239dc332cc978"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.4/levelrail-cli-linux-amd64"
      sha256 "83f998cf70498c3727dd13d40bbc41a3755b768e6d6b2a21e66bd213bebc7906"
    end
  end

  def install
    bin.install Dir["levelrail-cli-*"].first => "levelrail-cli"
    chmod 0555, bin/"levelrail-cli"
    generate_completions_from_executable(bin/"levelrail-cli", "completion", base_name: "levelrail-cli")
  end

  test do
    assert_match "deploy and run apps on your servers", shell_output("#{bin}/levelrail-cli help")
  end
end
