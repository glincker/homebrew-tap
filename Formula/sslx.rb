class Sslx < Formula
  desc "The modern way to work with certificates and TLS"
  homepage "https://github.com/glincker/sslx"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/glincker/sslx/releases/download/v#{version}/sslx-macos-aarch64"
      sha256 "3afa52bce4bea02a6e3114f72a6eb90a1ca74ca086840afe75e50e0c4bae3864"
    else
      url "https://github.com/glincker/sslx/releases/download/v#{version}/sslx-macos-x86_64"
      sha256 "2930ee0bc393f0dca17398be0a093d3034fcd332358edb8e5e9b2e0f1bc749fd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/glincker/sslx/releases/download/v#{version}/sslx-linux-aarch64"
      sha256 "8a8d763be83cb75a3ba8c33c49a3a0ba6d987d1ba31e44f123e23d9911ac29bf"
    else
      url "https://github.com/glincker/sslx/releases/download/v#{version}/sslx-linux-x86_64"
      sha256 "d055dda6447afbfbc86bf0cf722cc6b48f7354895e31f16c06f12bd773c11360"
    end
  end

  def install
    bin.install Dir["sslx*"].first => "sslx"
  end

  test do
    assert_match "sslx", shell_output("#{bin}/sslx --version")
  end
end
