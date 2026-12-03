class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "1.5.19"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.19/levelrail-cli-darwin-arm64"
      sha256 "b4de58a440bc8e863e8ff014c18231f993ac18c5cd19a0eea3a8b5fd0cf307e4"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.19/levelrail-cli-darwin-amd64"
      sha256 "428af9ca26c5e7de7920cb1c2b73123a350d39cfe94d8aaf757a4e2fac9167da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.19/levelrail-cli-linux-arm64"
      sha256 "d14d102ed50e33b648bb39313781cf3f0d9de9839d48686cb1353d3e9c58a563"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.19/levelrail-cli-linux-amd64"
      sha256 "0abb88e1e8b324738a6fffb8f8778718c42fde5a31d6ec01e53cf778ab9be322"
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
