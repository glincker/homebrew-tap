class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "2.1.6"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.6/levelrail-cli-darwin-arm64"
      sha256 "388bdc2616ee8cf7781091cced0489b7014da84970a22e75044991542057d137"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.6/levelrail-cli-darwin-amd64"
      sha256 "cb669192691f579daf7844fc0a55a426b684b86b3c9f1506b5c504adeaa7d4c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.6/levelrail-cli-linux-arm64"
      sha256 "cfc6efe6812ecf2e82e56bbad48e35d47244e39b08822257ad0761f4556516ad"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.6/levelrail-cli-linux-amd64"
      sha256 "768083332993a2b75d0f342048a142430fa112d666b435a8705b62782e0d0d79"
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
