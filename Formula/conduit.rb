class Conduit < Formula
  desc "Infersec conduit agent for connecting local LLMs to the cloud"
  homepage "https://infersec.ai"
  version "1.151.0"
  license :cannot_represent

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://files.infersec.ai/conduit/1.151.0/infersec-conduit-1.151.0-linux-x64.tar.gz"
    sha256 "5dcdaa473d100c68f363964bfc04c6abd5a35755a9f53461e25c7ac4b805212b"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://files.infersec.ai/conduit/1.151.0/infersec-conduit-1.151.0-macos-arm64.tar.gz"
    sha256 "8effbc79b4a83d49a377eaaefb676778a722d3847d3aaf98ba8d8c3fa2b1573d"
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
