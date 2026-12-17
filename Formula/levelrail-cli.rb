class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "1.8.0"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.8.0/levelrail-cli-darwin-arm64"
      sha256 "0ed2286c106b7a729a26cfd5553c8d48f2d6e2ef9b6e792dfeee4f8e0937c0f4"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.8.0/levelrail-cli-darwin-amd64"
      sha256 "e25212a5933265b4dcb51f1e87a6385f6d46ca54eb591a2365334b624c07d3a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.8.0/levelrail-cli-linux-arm64"
      sha256 "7884f18a58c6d919ca3a7a33df89d98638a9e6bbc0fb8ac8e3b452a8cec1ad81"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.8.0/levelrail-cli-linux-amd64"
      sha256 "65ed4f72027242dbd5e589130a60055c01009fc33e0dd974842b7557d23ec1ff"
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
