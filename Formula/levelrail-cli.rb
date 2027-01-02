class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "2.2.0"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v2.2.0/levelrail-cli-darwin-arm64"
      sha256 "e70d1e5ccb7ebef7ae6f4cd6cd28073f75310b861e5a346297f77cf6fbf98c28"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v2.2.0/levelrail-cli-darwin-amd64"
      sha256 "950e299565cb35db3f621d3f386898879dfce01fb4d21fafeeb0b21f4baf2ca2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v2.2.0/levelrail-cli-linux-arm64"
      sha256 "aab496b9f003a3bab6d5e5715b1b3204caaf46bbb57040c69e232ddf0ea32e97"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v2.2.0/levelrail-cli-linux-amd64"
      sha256 "b97318077e0b376961de7f51886978141db8250ffbaa46a0158d8641f7ee1c74"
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
