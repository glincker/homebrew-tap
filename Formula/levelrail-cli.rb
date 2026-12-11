class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "1.7.2"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.2/levelrail-cli-darwin-arm64"
      sha256 "5f0726310202bec92ac911971012be98bb353f0c771fb11eef333baddcf57e61"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.2/levelrail-cli-darwin-amd64"
      sha256 "57c1cba19db3c3db880cd157b874e883541d92ca051b3ac492cee7e6754efd41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.2/levelrail-cli-linux-arm64"
      sha256 "79387cd1c836c92213a99eb1a1215821b84365ea2b8d86b4198d5a2a2e756db3"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.2/levelrail-cli-linux-amd64"
      sha256 "b5f18bf351a198575a76cb3d3f5c71f23fd5ae9eb60735b14fe83dd5fa15b0be"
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
