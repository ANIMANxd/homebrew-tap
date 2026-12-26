class SylenixGuard < Formula
  desc "Deterministic authorization gateway for AI agent MCP tool traffic"
  homepage "https://github.com/ANIMANxd/sylenix-guard"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/ANIMANxd/sylenix-guard/releases/download/v0.3.0/sylenix-guard_0.3.0_darwin_amd64.tar.gz"
      sha256 "85aea147336b149539eb5a1610eddd75fef47ca9ec852ab07956048ab70f09e4"
    end
    on_arm do
      url "https://github.com/ANIMANxd/sylenix-guard/releases/download/v0.3.0/sylenix-guard_0.3.0_darwin_arm64.tar.gz"
      sha256 "0ffe5bb1a7d883c92c9c103e0914bc37472f895ffeda61ebe3242e9ca53e6316"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ANIMANxd/sylenix-guard/releases/download/v0.3.0/sylenix-guard_0.3.0_linux_amd64.tar.gz"
      sha256 "25cc994dd57c64c193724ab38edba824c1b2b3775689a5f48b2028d8154d54b6"
    end
    on_arm do
      url "https://github.com/ANIMANxd/sylenix-guard/releases/download/v0.3.0/sylenix-guard_0.3.0_linux_arm64.tar.gz"
      sha256 "2513e49d54450f9e70b135670f4e74c7227a81747ddac53a4bf95982d658086c"
    end
  end

  def install
    bin.install "sylenix-guard"
  end

  test do
    system "#{bin}/sylenix-guard", "policy", "print-default"
  end
end
