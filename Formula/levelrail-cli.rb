class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "2.1.2"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.2/levelrail-cli-darwin-arm64"
      sha256 "77d6675e9afe1888fa64156db2c554d1abf6755358b477427237359792122c52"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.2/levelrail-cli-darwin-amd64"
      sha256 "4f94d4c7d86bb9503c90ede5b97975e6671ff764b708a8c0a687ddb3e88a9d51"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.2/levelrail-cli-linux-arm64"
      sha256 "ea7817c6fafc888f0407ff12dccd5c0e6b854853175be71f2353b86b19099298"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.2/levelrail-cli-linux-amd64"
      sha256 "4d837f19ec8d7ba74284dca40028ff50baf0ac34fcebcff4487505a886019b71"
    end
  end

  def install
    bin.install Dir["levelrail-cli-*"].first => "levelrail-cli"
    chmod 0555, bin/"levelrail-cli"
    bin.install_symlink "levelrail-cli" => "lrail"
    generate_completions_from_executable(bin/"levelrail-cli", "completion", base_name: "levelrail-cli")
    generate_completions_from_executable(bin/"lrail", "completion", base_name: "lrail")
  end

  test do
    assert_match "deploy and run apps on your servers", shell_output("#{bin}/levelrail-cli help")
  end
end
