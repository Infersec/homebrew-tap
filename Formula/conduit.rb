class Conduit < Formula
  desc "Infersec conduit agent for connecting local LLMs to the cloud"
  homepage "https://infersec.ai"
  version "1.159.0"
  license :cannot_represent

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://files.infersec.ai/conduit/1.159.0/infersec-conduit-1.159.0-linux-x64.tar.gz"
    sha256 "637ef02163d30fe5320fb43cc67ee0f8b3ea9b50a10173aa534f8d015c2b1722"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://files.infersec.ai/conduit/1.159.0/infersec-conduit-1.159.0-macos-arm64.tar.gz"
    sha256 "ce2b61b735c079b6ba55a3fdd28faff5b90191d4167c4f0662ee633b5224bafd"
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
