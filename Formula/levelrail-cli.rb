class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "1.8.2"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.8.2/levelrail-cli-darwin-arm64"
      sha256 "29838a1ca8f1c9eae60162ec6d629b1d78d24c6e22a7cacba53b2900f2d089fb"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.8.2/levelrail-cli-darwin-amd64"
      sha256 "d97f71e7485707721f6b32bfb6d37298ff8ece4248b842a9241a2c9d226d227d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.8.2/levelrail-cli-linux-arm64"
      sha256 "b6a0020ce3b58b3f1524dc192dce65fffb25e5b33cb1ace4ef31f5332713f58a"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.8.2/levelrail-cli-linux-amd64"
      sha256 "b591ea720a21cde39087e0a93fcddcc1be458b407150b97e37fb71ec0e5aadcb"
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
