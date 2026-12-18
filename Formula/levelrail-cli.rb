class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "1.8.1"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.8.1/levelrail-cli-darwin-arm64"
      sha256 "d5e93611b6d6c0136da63b93bd83f006028f149adc97ea811e2f2701aefe1fd8"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.8.1/levelrail-cli-darwin-amd64"
      sha256 "1f281126bc74cadb430884d0a4f7e15d61a6bf76493e7e54725d053009965a56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.8.1/levelrail-cli-linux-arm64"
      sha256 "4c4c872387433be04ca69c053117f6713ed5caa3ff375d36ffdb87a7a094a162"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.8.1/levelrail-cli-linux-amd64"
      sha256 "626048ce97bba252a5baec18400d2c6083f087fa9fd555e1eaf62730e032febd"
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
