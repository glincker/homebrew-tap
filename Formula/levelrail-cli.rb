class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "1.6.2"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.6.2/levelrail-cli-darwin-arm64"
      sha256 "421a037a8ba10f7874943f946de139cbea3b7284a24e0b669ac677bd6f9ebd40"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.6.2/levelrail-cli-darwin-amd64"
      sha256 "a52cac6e9c6839dec2b719520000b82c280b6de7dbbc380b6bd4eee65794ac07"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.6.2/levelrail-cli-linux-arm64"
      sha256 "de60ffa621aaf2291f5df68edc4a08242a0aefa362a58d13b089b4095d112024"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.6.2/levelrail-cli-linux-amd64"
      sha256 "ceca58e5518ef1a851bc25ee969a91493af2f05ee43211bb5450d7f8b81e2ab3"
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
