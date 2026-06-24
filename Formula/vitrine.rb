class Vitrine < Formula
  desc "A desktop markdown/HTML viewer with annotatable review"
  homepage "https://github.com/pAIrprogio/vitrine"
  version "1.0.1"
  on_macos do
    on_arm do
      url "https://github.com/pAIrprogio/vitrine/releases/download/v1.0.1/vitrine-darwin-arm64"
      sha256 "7b8b49e21ae95271582aa06c97a4c44e6c15b744897cc107497dce85db586cc3"
    end
    on_intel do
      url "https://github.com/pAIrprogio/vitrine/releases/download/v1.0.1/vitrine-darwin-x64"
      sha256 "e43566bb0bf7fbd81ab3a17967a7f18b220c405a3b8ccd991d082708e22f7ae8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/pAIrprogio/vitrine/releases/download/v1.0.1/vitrine-linux-arm64"
      sha256 "efceedf06682aaa8591891b6c8d0bb04d3ce4f95c56107845367a90f3e35a67a"
    end
    on_intel do
      url "https://github.com/pAIrprogio/vitrine/releases/download/v1.0.1/vitrine-linux-x64"
      sha256 "4af27a77805d613c0023f56d859f028dd25c50f17325707cf138fec744a313cc"
    end
  end
  def install
    bin.install "vitrine-darwin-arm64" => "vitrine" if Hardware::CPU.arm? && OS.mac?
    bin.install "vitrine-darwin-x64" => "vitrine" if Hardware::CPU.intel? && OS.mac?
    bin.install "vitrine-linux-arm64" => "vitrine" if Hardware::CPU.arm? && OS.linux?
    bin.install "vitrine-linux-x64" => "vitrine" if Hardware::CPU.intel? && OS.linux?
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/vitrine --version")
  end
end
