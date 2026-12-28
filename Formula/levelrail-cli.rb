class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "2.1.4"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.4/levelrail-cli-darwin-arm64"
      sha256 "2250ee45fc9a35c872bf8fbf973a28be0083cf46a0cc412cbf3267a7596920de"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.4/levelrail-cli-darwin-amd64"
      sha256 "d3823d4ca6f726d78c3a6841fd6f2f6f73b5ef157a778c1c18b7b1a32e81a24e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.4/levelrail-cli-linux-arm64"
      sha256 "7cc14e1e09fefcdb6e0e07e3814d708b42e5d5151f9a6a90029f91825945f262"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.4/levelrail-cli-linux-amd64"
      sha256 "3b4f46e7b546ec4eabf3b441f6e2b0eeb4b81a87406fdee32d881d62c90e255a"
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
