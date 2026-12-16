class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "1.7.7"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.7/levelrail-cli-darwin-arm64"
      sha256 "f95e05b71ae1d733674c4d403434d9298b828fde557b734473411c00f5031415"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.7/levelrail-cli-darwin-amd64"
      sha256 "3a4138b71891fc92aaec350c5293cab5f63c7580f632fbdd0c0caf3af272f005"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.7/levelrail-cli-linux-arm64"
      sha256 "35209693910d9a9540f40acc9e6499495d61c618d1429cb622a4165575f197aa"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.7.7/levelrail-cli-linux-amd64"
      sha256 "2b6b5ab595a233aa26a35dc5598d60c60667b29f967f6866e6b0603b7846784a"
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
