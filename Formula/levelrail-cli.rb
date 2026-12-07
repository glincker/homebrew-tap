class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "1.6.1"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.6.1/levelrail-cli-darwin-arm64"
      sha256 "a0d4f9ce88eb337c58d7e7cbc3347698027619d9255d803f2b23ee060cee165c"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.6.1/levelrail-cli-darwin-amd64"
      sha256 "3a895aea52a8e71ab754b2f0822f9759faed781ac09f39b08fbbe2a6842e5e68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.6.1/levelrail-cli-linux-arm64"
      sha256 "8446a7276bd228d9b24600413b251dd9534091fa380b2a09fc352024ac82bc70"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.6.1/levelrail-cli-linux-amd64"
      sha256 "69fcc3817afc6426d5c9e80b7a56022a608b7958e12ad92ed9bbf538e6268b24"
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
