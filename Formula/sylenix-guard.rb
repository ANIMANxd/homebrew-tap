class SylenixGuard < Formula
  desc "Deterministic authorization gateway for AI agent MCP tool traffic"
  homepage "https://github.com/ANIMANxd/sylenix-guard"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/ANIMANxd/sylenix-guard/releases/download/v0.4.0/sylenix-guard_0.4.0_darwin_amd64.tar.gz"
      sha256 "9d25838b95dd6d01268e256c458bb2a854cf8e501e807cdab81ffba54f9f9383"
    end
    on_arm do
      url "https://github.com/ANIMANxd/sylenix-guard/releases/download/v0.4.0/sylenix-guard_0.4.0_darwin_arm64.tar.gz"
      sha256 "4ddbc7afe39d45fba8d382d4a3406852da3197a533a6431457167ba52a420d0f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ANIMANxd/sylenix-guard/releases/download/v0.4.0/sylenix-guard_0.4.0_linux_amd64.tar.gz"
      sha256 "e77b3525c4b846bf446fd1d85bad4dcb9645c1c0710a804a6d0c558c89a6618e"
    end
    on_arm do
      url "https://github.com/ANIMANxd/sylenix-guard/releases/download/v0.4.0/sylenix-guard_0.4.0_linux_arm64.tar.gz"
      sha256 "e57771f2e4bd9b65c7b1f2baa4e283c0062fe94956c0ff49d381f0e885e553f8"
    end
  end

  def install
    bin.install "sylenix-guard"
  end

  test do
    system "#{bin}/sylenix-guard", "policy", "print-default"
  end
end
