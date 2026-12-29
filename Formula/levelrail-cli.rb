class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "2.1.5"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.5/levelrail-cli-darwin-arm64"
      sha256 "a1b0efdfa5878a6d085e08afcd3dea331d953b590c04965d57335d7c2a5df2c5"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.5/levelrail-cli-darwin-amd64"
      sha256 "61b9f6bb607856b715be8fd6020d489bf4e42ba6d4b8bd295fa888743d167e5a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.5/levelrail-cli-linux-arm64"
      sha256 "9d80d3a694bf12d34af1711d6a48bf714b2a8f634e0aa98f8e4cc10aa7a82839"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.5/levelrail-cli-linux-amd64"
      sha256 "d75a28ce73b9d30f4948f04fb543170719366887a58c81a66917e54a8c93bd19"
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
