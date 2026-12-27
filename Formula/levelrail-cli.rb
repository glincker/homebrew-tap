class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "2.1.3"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.3/levelrail-cli-darwin-arm64"
      sha256 "45cfa22fb9ee4a347e653ddb49e7fc719dcb5f3c40e265f1a93bee2f61ab1d59"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.3/levelrail-cli-darwin-amd64"
      sha256 "6ae6b15c02f0f8724c5cab64a3e37d9d1d38a788ba3386c8c5d9b8ca9ae85904"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.3/levelrail-cli-linux-arm64"
      sha256 "79686463c658c02ab749b1c9db38797fbbfad280a0a4bec779ba9fb33022736a"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.3/levelrail-cli-linux-amd64"
      sha256 "8acacb723cec6cd3a1a412d544c214b7d0398dcafda6a6411e09e1e192cde1da"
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
