class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "1.7.5"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.5/levelrail-cli-darwin-arm64"
      sha256 "53f281b7d282bf6dca546ff4908ef4c5b62fbe6095667c5fed3906ffb75b2427"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.5/levelrail-cli-darwin-amd64"
      sha256 "c9e4134bd38eb07303a32e76ddb26715f2b4e70d594f15027513100a8271e980"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.5/levelrail-cli-linux-arm64"
      sha256 "dbb48f91ab4e0565a0583e7e33e5cd3b3da0164ffb7af2bc9bd314714b67aeab"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.5/levelrail-cli-linux-amd64"
      sha256 "aec1578e1741121bc0e74b8ac005a952767c09262b35f5a0324ab22382a9f6d5"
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
