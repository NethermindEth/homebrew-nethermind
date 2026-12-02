class Nethermind < Formula
  desc "A robust execution client for Ethereum node operators."
  homepage "https://nethermind.io/nethermind-client"
  license "LGPL-3.0-only"
  version "2.3.0"
  
  case
  when OS.mac? && Hardware::CPU.intel?
    url "https://github.com/NethermindEth/nethermind/releases/download/2.3.0/nethermind-2.3.0-8b187c8c-macos-x64.zip"
    sha256 "7f8aad2d5fe4ac8d62b141900075f8e5f7f8fa3dd0bd842ccc0f7de909cf8402"
  when OS.mac? && Hardware::CPU.arm?
    url "https://github.com/NethermindEth/nethermind/releases/download/2.3.0/nethermind-2.3.0-8b187c8c-macos-arm64.zip"
    sha256 "f9a8df2448907df0599a3f9c29f43eabed1db2c56172e5c7dfdb74df0d585441"
  else
    odie "Platform not supported"
  end

  def install
    bin.install Dir['./chainspec']
    bin.install Dir['./configs']
    bin.install Dir['./Data']
    bin.install Dir['./keystore']
    bin.install Dir['./plugins']
    bin.install Dir['./nethermind']
    bin.install Dir['./NLog.config']
  end

  test do
    system "false"
  end
end
