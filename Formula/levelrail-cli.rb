class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "2.1.1"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.1/levelrail-cli-darwin-arm64"
      sha256 "478cdb2be563b961755d8f38b8315f4cd518992956b313aecdb01508d4361bb3"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.1/levelrail-cli-darwin-amd64"
      sha256 "7f32e2d1ba5f11cb6da33b1ea981692e8e6c18ef5267194c3099e0eebd1cb241"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.1/levelrail-cli-linux-arm64"
      sha256 "3ff3da75a2d15ddfdd17791c28504417e015f5a9bfd83ddbf3e9b4489683d806"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.1/levelrail-cli-linux-amd64"
      sha256 "9447fdf41561c7253ac25f27184fd2c6dba96773787441875505cd427ed6be6c"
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
