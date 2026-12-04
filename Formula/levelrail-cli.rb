class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "1.5.20"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.20/levelrail-cli-darwin-arm64"
      sha256 "1a94793cb873a7467dcab658100f9608ef94daa32bf4444b87650e08acfdfb1d"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.20/levelrail-cli-darwin-amd64"
      sha256 "4dafbcaa34678942d8cfb475d351ab1e43c1e0115111a8ad4d974a598653338b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.20/levelrail-cli-linux-arm64"
      sha256 "ffc2beed459dd5e8c64bf8c42d28e6f46f2100baea93a31bda194f6d28335b89"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.20/levelrail-cli-linux-amd64"
      sha256 "62c6fda8097cd88e3a91722a3f1c8eed5fa03d57834aad7e327bb09f44d541d2"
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
