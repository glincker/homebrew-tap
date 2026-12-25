class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "2.1.0"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.0/levelrail-cli-darwin-arm64"
      sha256 "cd3dbf0d18ffa434f7aa87727aac18e118fdd9b92d0d91bf8ed23519ee7897ad"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.0/levelrail-cli-darwin-amd64"
      sha256 "75b950a4d2f3a27c082e20ea231c2fe1eab2a98c13cbdb8b8bd3f6a7de5de5fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.0/levelrail-cli-linux-arm64"
      sha256 "5b66e1aaf56a7b8064d673131e06a5286478d16c91ed053e8b302201f0b40e24"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.0/levelrail-cli-linux-amd64"
      sha256 "d2f85f946e5afe83eade9011e250cf2d6d6fe9c0fb824ff2fa2a5408e220d667"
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
