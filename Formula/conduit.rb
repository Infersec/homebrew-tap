class Conduit < Formula
  desc "Infersec conduit agent for connecting local LLMs to the cloud"
  homepage "https://infersec.ai"
  version "1.163.0"
  license :cannot_represent

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://files.infersec.ai/conduit/1.163.0/infersec-conduit-1.163.0-linux-x64.tar.gz"
    sha256 "382f71ff5b14db64fd0d8a3e8d1edf972d5c9c9a1b6fca18687d969e638d1c0d"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://files.infersec.ai/conduit/1.163.0/infersec-conduit-1.163.0-macos-arm64.tar.gz"
    sha256 "fdc36d4abe525abf83241dae635967bf1c73cc675d962f565781a8fddba60fef"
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
