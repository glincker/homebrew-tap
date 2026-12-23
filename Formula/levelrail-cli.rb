class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "2.0.0"
  license "Apache-2.0"

  conflicts_with "levelrail", because: "both install bin/levelrail-cli"

  deprecate! date: "2026-11-30", because: "the CLI is now in homebrew-core, install it with: brew install levelrail"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v2.0.0/levelrail-cli-darwin-arm64"
      sha256 "657022e1a0b9c99cad302c8861ca2c37ccf83add61031a27ab5da3f649ff83c1"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v2.0.0/levelrail-cli-darwin-amd64"
      sha256 "7147b556ea76c54ddc446d5417b48bc5204052584cde23851a39b6ca4bbefa29"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v2.0.0/levelrail-cli-linux-arm64"
      sha256 "23dd5ee4201e4c93beefc14d7da5e24b3e78a1f692d0b66a42a57de6e1ba7575"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v2.0.0/levelrail-cli-linux-amd64"
      sha256 "5de44a1e51b32a13ef4020391c1cb1462008036b69c045639db695f114ba524c"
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
