class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "1.5.17"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.17/levelrail-cli-darwin-arm64"
      sha256 "3900b6f34ac169065df10341b5d485c0f77a879593508a8aed3a619faad22afa"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.17/levelrail-cli-darwin-amd64"
      sha256 "1d9a73f63151bc071c0f7a5a6229a5f658aa2f7cb289058bb87b9224aabc2c2e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.17/levelrail-cli-linux-arm64"
      sha256 "db97a9999ce0ac8b9ca1664675057d350ea1c87f9a41541fe2996b0128c77e38"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.17/levelrail-cli-linux-amd64"
      sha256 "8c33fd1d42964ed3ba76ce4fdf3d09d8afeb1f9cf15028c2ca4be95627e62e71"
    end
  end

  def install
    bin.install Dir["levelrail-cli-*"].first => "levelrail-cli"
    chmod 0555, bin/"levelrail-cli"
    generate_completions_from_executable(bin/"levelrail-cli", "completion")
  end

  test do
    assert_match "deploy and run apps on your servers", shell_output("#{bin}/levelrail-cli help")
  end
end
