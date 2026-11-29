class LevelrailCli < Formula
  desc "Command line client for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "1.5.16"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.16/levelrail-cli-darwin-arm64"
      sha256 "51edc7564235731d96f50f2fff0733672899948fb93188285030430050e0ef5e"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.16/levelrail-cli-darwin-amd64"
      sha256 "2aa7fd9c0d9b97cf247323179f2b8854334db93bd2ce68655b381c4beccc7c6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.16/levelrail-cli-linux-arm64"
      sha256 "2af5083f73bf153ca9568b27bfb96f868878e1e7f09c70e2b513995403f245bd"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v1.5.16/levelrail-cli-linux-amd64"
      sha256 "1402a1b6a88c12ccaf70d2338585e780db8163f0e51aafe5bee97ce13c7e9ecc"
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
