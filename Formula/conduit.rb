class Conduit < Formula
  desc "Infersec conduit agent for connecting local LLMs to the cloud"
  homepage "https://infersec.ai"
  version "1.160.0"
  license :cannot_represent

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://files.infersec.ai/conduit/1.160.0/infersec-conduit-1.160.0-linux-x64.tar.gz"
    sha256 "cddb811723642fc2e519c712e2b4c63d65b31baaf9b0d5c8adcc9bcccca0b4f6"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://files.infersec.ai/conduit/1.160.0/infersec-conduit-1.160.0-macos-arm64.tar.gz"
    sha256 "afb6b67476d34cd38e3258ade48c2fc2e43bc55cc32e2c81edec9170810ef61b"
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
