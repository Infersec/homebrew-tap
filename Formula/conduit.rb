class Conduit < Formula
  desc "Infersec conduit agent for connecting local LLMs to the cloud"
  homepage "https://infersec.ai"
  version "1.156.0"
  license :cannot_represent

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://files.infersec.ai/conduit/1.156.0/infersec-conduit-1.156.0-linux-x64.tar.gz"
    sha256 "4d50ad27cdf725f2730a053ad0515af2082f18715a8dc9a099ba2718346e4f71"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://files.infersec.ai/conduit/1.156.0/infersec-conduit-1.156.0-macos-arm64.tar.gz"
    sha256 "0537f50af5d568b2c9bd1ae942d88f22638d3a483917c3bb2964278967a44eaa"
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
