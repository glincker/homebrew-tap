class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "1.7.3"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.3/levelrail-cli-darwin-arm64"
      sha256 "5df8fb6ad1ac0790bdde4a4b38f3b89675ae9137417d827a013db8a686327b14"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.3/levelrail-cli-darwin-amd64"
      sha256 "c6cc8fcbc12254ea578396ecbfbc5428f2e804d79eac35fa2139318ce7b7f892"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.3/levelrail-cli-linux-arm64"
      sha256 "af97a114e54b92c042bb0a2e3d34a6c5803ab349035af99db528dfc746faa0b3"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.3/levelrail-cli-linux-amd64"
      sha256 "47957a24fff11959a3f9454a6499358b9d50be8f33bcf0623ec824cdeee79465"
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
