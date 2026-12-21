class Conduit < Formula
  desc "Infersec conduit agent for connecting local LLMs to the cloud"
  homepage "https://infersec.ai"
  version "1.155.0"
  license :cannot_represent

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://files.infersec.ai/conduit/1.155.0/infersec-conduit-1.155.0-linux-x64.tar.gz"
    sha256 "4967987e74bba8274c85ed145bc37d114916f535f3cd60bc4e818b63213077ea"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://files.infersec.ai/conduit/1.155.0/infersec-conduit-1.155.0-macos-arm64.tar.gz"
    sha256 "8aa6892d8ebd4adc2a88a7330f4a5843447adb4a43e002f17114cfd9dc99d32a"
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
