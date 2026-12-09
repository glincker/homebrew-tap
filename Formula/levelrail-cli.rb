class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "1.6.3"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.6.3/levelrail-cli-darwin-arm64"
      sha256 "0943ac2fc90030ec3439c8344dcb49d50f44071eb086fcb1865dab99bec314fc"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.6.3/levelrail-cli-darwin-amd64"
      sha256 "aaf112792635c744600091d7243b461ae0b6d49243c00f4394f984ac47c681fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.6.3/levelrail-cli-linux-arm64"
      sha256 "35097546a340e8556729a1bc2868ce5c756eb1c082b8194ef32991c602bdaf74"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.6.3/levelrail-cli-linux-amd64"
      sha256 "e42e88b8f91c2718785dff5e82848046ecafe0c3bfa994c79d461988c89f0ccd"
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
