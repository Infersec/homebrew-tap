class Conduit < Formula
  desc "Infersec conduit agent for connecting local LLMs to the cloud"
  homepage "https://infersec.ai"
  version "1.159.1"
  license :cannot_represent

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://files.infersec.ai/conduit/1.159.1/infersec-conduit-1.159.1-linux-x64.tar.gz"
    sha256 "e2a13b22f7ab0a29e1ad1a254f8b1b19dabb119d20ff5e6827060a5778b0f4f1"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://files.infersec.ai/conduit/1.159.1/infersec-conduit-1.159.1-macos-arm64.tar.gz"
    sha256 "36f3bd1453937ffa28c1079e2b21ef2392e7a796ea04ab69a47d214704535798"
  else
    on_macos do
      raise "Infersec Conduit provides macOS arm64 and Linux x64 builds. On Intel Macs use: npx @infersec/conduit"
    end
    on_linux do
      raise "Infersec Conduit provides Linux x64 builds. On Linux arm64 use: npx @infersec/conduit"
    end
  end

  def install
    bin.install "infersec-conduit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/infersec-conduit --version")
  end
end
