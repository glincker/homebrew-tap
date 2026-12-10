class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "1.7.1"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.1/levelrail-cli-darwin-arm64"
      sha256 "3ad3c65831d015277e082d7eb6dc71e896e31322185f8a5321f2e1f577b41e04"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.1/levelrail-cli-darwin-amd64"
      sha256 "fb5ed799334ce6efff029bc62ae680a1fb970a17fd81dce8f73fad419a1e987c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.1/levelrail-cli-linux-arm64"
      sha256 "a3c3e1c784ba64b8bd510cb17768a586a54c959ef2cddba0fc27ece7a6531d7b"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.1/levelrail-cli-linux-amd64"
      sha256 "5c4669a71846b7a0711bfff26e851b2265c89081e8369dfcaa9bb655be33c8ba"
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
