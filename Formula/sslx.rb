class Sslx < Formula
  desc "The modern way to work with certificates and TLS"
  homepage "https://github.com/glincker/sslx"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/glincker/sslx/releases/download/v#{version}/sslx-macos-aarch64"
      sha256 "94d22b46df2f728d5d673b9d879a60d054de06cc7a6f898e75268bf8dc8f1891"
    else
      url "https://github.com/glincker/sslx/releases/download/v#{version}/sslx-macos-x86_64"
      sha256 "ada3da1a5a4c642f1c36135c4954440e08c680578530134410b7241f3914b50b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/glincker/sslx/releases/download/v#{version}/sslx-linux-aarch64"
      sha256 "560bf376b4582f1790059e7c82f37b51846e6e9a0d807f6aa31ac173388c3ab4"
    else
      url "https://github.com/glincker/sslx/releases/download/v#{version}/sslx-linux-x86_64"
      sha256 "7420adcb79054ad499381927ded444210379466b97ecbceaccbb0d08f7a94893"
    end
  end

  def install
    bin.install Dir["sslx*"].first => "sslx"
  end

  test do
    assert_match "sslx", shell_output("#{bin}/sslx --version")
  end
end
