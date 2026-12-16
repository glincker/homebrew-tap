class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "1.7.6"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.6/levelrail-cli-darwin-arm64"
      sha256 "0c32ba49390c51edfab21c1da4f9fa48951f73f60d25f7e8c8bc4fc58ae9b201"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.6/levelrail-cli-darwin-amd64"
      sha256 "66ab733cb1bd0464859b5cbfe13665492bbf0ea062ca48189a096127b7c37764"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.6/levelrail-cli-linux-arm64"
      sha256 "2228a9c817f3ecae39f81532a32a01a2d67d1428620b9b8e697ba6b5ab0e2c57"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.6/levelrail-cli-linux-amd64"
      sha256 "4f8d1a349e10573fbcae3aea4c6e2067868772dc788029f547f76ce8ef5ad845"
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
