class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "1.5.18"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.18/levelrail-cli-darwin-arm64"
      sha256 "123b1bcd7bcbfd049119c41ebc9a4ffecbe618fbc34ef302f9ba8660f47aa4e6"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.18/levelrail-cli-darwin-amd64"
      sha256 "caec739a3b534102000305a3657786ab882565bbd3be05aee3218a31099b5d80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.18/levelrail-cli-linux-arm64"
      sha256 "c215b612aac7f3374eceebb3ba5ac935e23bb0af1f464fb864cf4bdd672ac751"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.18/levelrail-cli-linux-amd64"
      sha256 "e3a082d0389e2ebf480d5ce7aea6536cb54a62a4bd9c172ea53fd49fbcea4734"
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
