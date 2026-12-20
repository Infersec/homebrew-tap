class Conduit < Formula
  desc "Infersec conduit agent for connecting local LLMs to the cloud"
  homepage "https://infersec.ai"
  version "1.154.1"
  license :cannot_represent

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://files.infersec.ai/conduit/1.154.1/infersec-conduit-1.154.1-linux-x64.tar.gz"
    sha256 "442cdf63459b786c501b65c4d86f2afc18482473f9baf14ada9a98a449b5e806"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://files.infersec.ai/conduit/1.154.1/infersec-conduit-1.154.1-macos-arm64.tar.gz"
    sha256 "41df314e068e06c0673637f0d517c3c335aa0bef2d2598c01489bd354c3857c6"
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
