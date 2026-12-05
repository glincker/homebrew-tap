class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "1.6.0"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.6.0/levelrail-cli-darwin-arm64"
      sha256 "21d6bed59c5e7adcf035eb884e455b3e8c507915244dd6f2360ef5cb83d76080"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.6.0/levelrail-cli-darwin-amd64"
      sha256 "09364aaf8448d93a501d945dcdb30b49f8b2b0e9a680e517530d4591d06150db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.6.0/levelrail-cli-linux-arm64"
      sha256 "7b823c96f08f09fbe97e266703adedc2a6d3fdb95d62a71346ed3ae04808346e"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.6.0/levelrail-cli-linux-amd64"
      sha256 "ba6a0495f04f9076ac3e3a267b20094c145b3de44a01846d7105bd88f61fdf45"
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
